const { createHash } = require('node:crypto');
const { Readable } = require('node:stream');
const { S3Client, HeadObjectCommand, GetObjectCommand } = require('@aws-sdk/client-s3');
const yauzl = require('yauzl');

const MAX_METADATA_BYTES = 1024 * 1024;
const MAX_ZIP_ENTRIES = 1024;
const s3 = new S3Client();

// Read only the ZIP directory and metadata entry. All reads are conditional on
// the same ETag; the EEG CSV is never extracted or buffered by the router.
class S3ZipReader extends yauzl.RandomAccessReader {
    constructor(client, bucket, key, size, etag) {
        super();
        this.client = client;
        this.bucket = bucket;
        this.key = key;
        this.size = size;
        this.etag = etag;
    }

    _readStreamForRange(start, end) {
        const reader = this;
        return Readable.from((async function* () {
            if (start < 0 || end <= start || end > reader.size) {
                throw new Error('Invalid ZIP byte range');
            }
            const response = await reader.client.send(new GetObjectCommand({
                Bucket: reader.bucket,
                Key: reader.key,
                Range: `bytes=${start}-${end - 1}`,
                IfMatch: reader.etag
            }));
            const body = response.Body;
            try {
                if (!body || response.ContentLength !== end - start ||
                    response.ContentRange !== `bytes ${start}-${end - 1}/${reader.size}`) {
                    throw new Error('Unexpected S3 byte-range response');
                }
                for await (const chunk of body) {
                    yield chunk;
                }
            } finally {
                body?.destroy?.();
            }
        })(), { objectMode: false });
    }
}

function openZip(reader, size) {
    return new Promise((resolve, reject) => {
        yauzl.fromRandomAccessReader(reader, size, {
            lazyEntries: true,
            autoClose: false,
            validateEntrySizes: true
        }, (error, zip) => error ? reject(error) : resolve(zip));
    });
}

function openEntry(zip, entry) {
    return new Promise((resolve, reject) => {
        zip.openReadStream(entry, (error, stream) => error ? reject(error) : resolve(stream));
    });
}

async function readMetadataEntry(zip, entry) {
    if (entry.uncompressedSize > MAX_METADATA_BYTES ||
        entry.compressedSize > 2 * MAX_METADATA_BYTES) {
        throw new Error('Session metadata exceeds size limit');
    }

    const stream = await openEntry(zip, entry);
    const chunks = [];
    let length = 0;
    try {
        for await (const chunk of stream) {
            length += chunk.length;
            if (length > MAX_METADATA_BYTES) {
                throw new Error('Session metadata exceeds size limit');
            }
            chunks.push(chunk);
        }
    } finally {
        stream.destroy();
    }

    const raw = Buffer.concat(chunks).toString('utf8').replace(/^\uFEFF/, '');
    let metadata;
    try {
        metadata = JSON.parse(raw);
    } catch {
        throw new Error('Session metadata is not valid JSON');
    }
    if (!metadata || typeof metadata !== 'object' || Array.isArray(metadata)) {
        throw new Error('Session metadata must be a JSON object');
    }
    return metadata;
}

async function readSessionMetadata(client, bucket, key) {
    const { ContentLength: size, ETag: etag } = await client.send(
        new HeadObjectCommand({ Bucket: bucket, Key: key })
    );
    if (!Number.isSafeInteger(size) || size < 22 || !etag) {
        throw new Error('Invalid session ZIP size or missing ETag');
    }

    const zip = await openZip(new S3ZipReader(client, bucket, key, size, etag), size);
    try {
        if (zip.entryCount > MAX_ZIP_ENTRIES) {
            throw new Error('Session ZIP contains too many entries');
        }

        // Read the whole directory (not the entry data) to reject ambiguous
        // duplicate metadata entries rather than selecting one arbitrarily.
        return await new Promise((resolve, reject) => {
            let metadata = null;
            let seen = false;
            let finished = false;
            const fail = error => {
                if (!finished) {
                    finished = true;
                    reject(error);
                }
            };
            zip.on('error', fail);
            zip.on('end', () => {
                if (!finished) {
                    finished = true;
                    resolve(metadata);
                }
            });
            zip.on('entry', entry => {
                if (finished) return;
                if (entry.fileName.toLowerCase() !== 'metadata.json') {
                    zip.readEntry();
                    return;
                }
                if (seen) {
                    fail(new Error('Session ZIP contains duplicate metadata.json entries'));
                    return;
                }
                seen = true;
                readMetadataEntry(zip, entry).then(value => {
                    if (!finished) {
                        metadata = value;
                        zip.readEntry();
                    }
                }).catch(fail);
            });
            zip.readEntry();
        });
    } finally {
        zip.close();
    }
}

function validateInput(event) {
    const { s3Bucket, s3Key, userId, sessionName, sessionId } = event || {};
    if (![s3Bucket, s3Key, userId, sessionName].every(value =>
        typeof value === 'string' && value.trim().length > 0)) {
        throw new Error('Bucket, key, user and session name are required');
    }
    const id = String(sessionId);
    if (!/^\d+$/.test(id) || !Number.isSafeInteger(Number(id))) {
        throw new Error('A numeric session ID is required');
    }
    const parts = s3Key.split('/');
    if (parts.length < 3 || parts[0] !== userId || parts[1] !== sessionName ||
        !s3Key.toLowerCase().endsWith('.zip')) {
        throw new Error('Session ZIP path does not match the user and session');
    }
    return { s3Bucket, s3Key, userId, sessionName, sessionId: String(Number(id)) };
}

function routeSession(metadata, event) {
    const input = validateInput(event);
    const sessionType = typeof metadata?.SessionType === 'string'
        ? metadata.SessionType.trim().toUpperCase() : '';

    if (sessionType === 'NF' || sessionType === 'NEUROFEEDBACK') {
        return { paradigm: 'NF', trainClassifier: false };
    }

    // MI training is explicit; RunClassifier controls online use, not training.
    if (['NEUROGAME', 'MI', 'NEURON1'].includes(sessionType)) {
        return { paradigm: 'MI', trainClassifier: true };
    }

    // Never send missing or unrecognised session types to the MI trainer.
    // Both mVEP upload spellings share the same internal paradigm and job ID.
    if (!['MVEP', 'NEUROMVEP'].includes(sessionType)) {
        throw new Error('Unsupported SessionType: expected NeuroGame, MI, Neuron1, NeuroMVEP, MVEP, NF or NeuroFeedback');
    }

    if (metadata.TrainClassifier !== undefined && typeof metadata.TrainClassifier !== 'boolean') {
        throw new Error('MVEP TrainClassifier must be a boolean when provided');
    }
    if (metadata.TrainClassifier === false) {
        return { paradigm: 'MVEP', trainClassifier: false };
    }
    // The validated upload path and session ID identify the cloud session.
    // Recording metadata may retain a different local session name.

    // The same logical upload always receives the same numeric classifier ID
    // and full training job ID. The trainer guards against hash collisions
    // and changed input content. Replaced recordings require a new session.
    const hash = createHash('sha256').update(JSON.stringify([
        'MVEP', input.s3Bucket, input.s3Key, input.userId, input.sessionName, input.sessionId
    ])).digest('hex');
    // 13 hex digits fit safely in both JavaScript Number and the C# API.
    const classifierId = String(parseInt(hash.slice(0, 13), 16) || 1);
    return {
        paradigm: 'MVEP',
        trainClassifier: true,
        classifierId,
        trainingJobId: `mvep-${hash}`
    };
}

function createHandler(client, uploadBucket) {
    return async event => {
        const input = validateInput(event);
        if (!uploadBucket || input.s3Bucket !== uploadBucket) {
            throw new Error('Session is not in the configured EEG upload bucket');
        }
        const metadata = await readSessionMetadata(client, input.s3Bucket, input.s3Key);
        return routeSession(metadata, input);
    };
}

exports.handler = createHandler(s3, process.env.UPLOAD_BUCKET);
exports.createHandler = createHandler;
exports.readSessionMetadata = readSessionMetadata;
exports.routeSession = routeSession;
