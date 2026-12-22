const assert = require('node:assert/strict');
const test = require('node:test');
const { Readable } = require('node:stream');
const { HeadObjectCommand, GetObjectCommand } = require('@aws-sdk/client-s3');
const { createHandler, readSessionMetadata, routeSession } = require('./app');

const input = {
    s3Bucket: 'test-upload',
    s3Key: 'test-user/MVEPTestSession/MVEPTestSession.zip',
    userId: 'test-user',
    sessionName: 'MVEPTestSession',
    sessionId: '123'
};

const mvep = {
    SessionType: 'MVEP',
    SessionName: 'MVEPTestSession',
    Frequency: 125,
    EEGChannels: 8,
    TriggerChannels: 1,
    RunClassifier: false
};

// Synthetic stored ZIP with no participant data. yauzl parses the same ZIP
// directory format as the real recordings; a mock serves actual byte ranges.
function syntheticZip(entries) {
    const local = [];
    const central = [];
    let offset = 0;
    for (const [name, body] of entries) {
        const data = Buffer.from(body);
        const fileName = Buffer.from(name);
        const header = Buffer.alloc(30);
        header.writeUInt32LE(0x04034b50, 0);
        header.writeUInt16LE(20, 4);
        header.writeUInt32LE(data.length, 18);
        header.writeUInt32LE(data.length, 22);
        header.writeUInt16LE(fileName.length, 26);
        local.push(header, fileName, data);
        const directory = Buffer.alloc(46);
        directory.writeUInt32LE(0x02014b50, 0);
        directory.writeUInt16LE(20, 4);
        directory.writeUInt16LE(20, 6);
        directory.writeUInt32LE(data.length, 20);
        directory.writeUInt32LE(data.length, 24);
        directory.writeUInt16LE(fileName.length, 28);
        directory.writeUInt32LE(offset, 42);
        central.push(directory, fileName);
        offset += header.length + fileName.length + data.length;
    }
    const centre = Buffer.concat(central);
    const end = Buffer.alloc(22);
    end.writeUInt32LE(0x06054b50, 0);
    end.writeUInt16LE(entries.length, 8);
    end.writeUInt16LE(entries.length, 10);
    end.writeUInt32LE(centre.length, 12);
    end.writeUInt32LE(offset, 16);
    return Buffer.concat([...local, centre, end]);
}

function mockS3(zip, options = {}) {
    const requests = [];
    const etag = '"immutable-test-object"';
    return {
        requests,
        async send(command) {
            requests.push(command.input);
            if (command instanceof HeadObjectCommand) {
                return { ContentLength: zip.length, ETag: etag };
            }
            assert.ok(command instanceof GetObjectCommand);
            assert.equal(command.input.IfMatch, etag);
            if (options.failRange) throw new Error('PreconditionFailed');
            const match = /^bytes=(\d+)-(\d+)$/.exec(command.input.Range);
            assert.ok(match);
            const start = Number(match[1]);
            const end = Number(match[2]);
            const bytes = zip.subarray(start, end + 1);
            return {
                ContentRange: `bytes ${start}-${end}/${zip.length}`,
                ContentLength: bytes.length,
                Body: Readable.from([bytes])
            };
        }
    };
}

test('recognised MI games train regardless of online classifier use', () => {
    for (const metadata of [
        { SessionType: 'NeuroGame', RunClassifier: true },
        { SessionType: 'Neuron1', RunClassifier: true },
        { SessionType: 'MI', TrainClassifier: false },
        { SessionType: ' neurogame ', RunClassifier: false }
    ]) {
        assert.deepEqual(routeSession(metadata, input), { paradigm: 'MI', trainClassifier: true });
    }
});

test('missing, invalid and unsupported session types never fall back to MI', () => {
    for (const metadata of [
        null, {}, { RunClassifier: false }, { SessionType: '' },
        { SessionType: '   ' }, { SessionType: null }, { SessionType: 1 },
        { SessionType: 'UnknownParadigm' }, { SessionType: 'NeuroNF' }
    ]) {
        assert.throws(() => routeSession(metadata, input), /Unsupported SessionType/);
    }
});

test('representative MVEP trains despite RunClassifier false; flag is independently optional', () => {
    const first = routeSession(mvep, input);
    assert.equal(first.paradigm, 'MVEP');
    assert.equal(first.trainClassifier, true);
    assert.ok(Number.isSafeInteger(Number(first.classifierId)));
    assert.ok(Number(first.classifierId) > 0);
    assert.match(first.trainingJobId, /^mvep-[a-f0-9]{64}$/);
    assert.deepEqual(routeSession({ ...mvep, TrainClassifier: true }, input), first);
    assert.deepEqual(routeSession({ ...mvep, TrainClassifier: false }, input), {
        paradigm: 'MVEP', trainClassifier: false
    });
    assert.throws(() => routeSession({ ...mvep, TrainClassifier: 'false' }, input), /boolean/);
});

test('Unity NeuroMVEP and legacy MVEP train identically, including training flags and job IDs', () => {
    const expected = routeSession(mvep, input);
    for (const type of ['NeuroMVEP', ' neuromvep ', 'MVEP', 'mvep']) {
        const metadata = { ...mvep, SessionType: type };
        assert.deepEqual(routeSession(metadata, input), expected);
        assert.deepEqual(routeSession({ ...metadata, TrainClassifier: true }, input), expected);
        assert.deepEqual(routeSession({ ...metadata, TrainClassifier: false }, input), {
            paradigm: 'MVEP', trainClassifier: false
        });
        assert.throws(() => routeSession({ ...metadata, TrainClassifier: 'false' }, input), /boolean/);
        assert.deepEqual(routeSession({ ...metadata, SessionName: 'LocalRecording' }, input), expected);
    }
});

test('classifier and job IDs are stable across retries and distinct for different uploads', () => {
    const first = routeSession(mvep, input);
    assert.deepEqual(routeSession(mvep, input), first);
    const second = routeSession(mvep, { ...input, sessionId: '124' });
    const third = routeSession(mvep, { ...input, s3Key: 'test-user/MVEPTestSession/new.zip' });
    assert.notEqual(first.classifierId, second.classifierId);
    assert.notEqual(first.trainingJobId, second.trainingJobId);
    assert.notEqual(first.classifierId, third.classifierId);
    assert.notEqual(first.trainingJobId, third.trainingJobId);
});

test('NF never trains a classifier', () => {
    for (const type of ['NF', 'neurofeedback']) {
        assert.deepEqual(routeSession({ SessionType: type, TrainClassifier: true }, input), {
            paradigm: 'NF', trainClassifier: false
        });
    }
});

test('reject upload-path identity mismatches and invalid session IDs', () => {
    assert.throws(() => routeSession(mvep, { ...input, s3Key: 'other/MVEPTestSession/test.zip' }), /path/);
    assert.throws(() => routeSession(mvep, { ...input, s3Key: 'test-user/OtherSession/test.zip' }), /path/);
    assert.throws(() => routeSession(mvep, { ...input, s3Key: 'test-user/MVEPTestSession/data.csv' }), /path/);
    assert.throws(() => routeSession(mvep, { ...input, sessionId: 'NaN' }), /session ID/);
});

test('metadata SessionName is optional and does not affect the upload identity', async () => {
    const upload = { ...input, sessionName: 'CloudTrainingTask', s3Key: 'test-user/CloudTrainingTask/sessionName.zip' };
    const expected = routeSession(mvep, upload);
    const { SessionName, ...noSessionName } = mvep;
    for (const metadata of [
        noSessionName,
        { ...mvep, SessionName: 'OriginalLocalRecording' },
        { ...mvep, SessionName: '' },
        { ...mvep, SessionName: null }
    ]) {
        for (const type of ['MVEP', 'NeuroMVEP']) {
            const recording = { ...metadata, SessionType: type };
            assert.deepEqual(routeSession(recording, upload), expected);
            const client = mockS3(syntheticZip([['data.csv', '1,2,3'], ['metadata.json', JSON.stringify(recording)]]));
            assert.deepEqual(await createHandler(client, upload.s3Bucket)(upload), expected);
        }
    }
    assert.notEqual(expected.classifierId, routeSession(mvep, input).classifierId);
    assert.notEqual(expected.trainingJobId, routeSession(mvep, input).trainingJobId);
});

test('the handler reads metadata through bounded S3 ranges, not the EEG file', async () => {
    const eeg = Buffer.alloc(2 * 1024 * 1024, 42);
    const unityMvep = { ...mvep, SessionType: 'NeuroMVEP' };
    const zip = syntheticZip([['data.csv', eeg], ['metadata.json', JSON.stringify(unityMvep)]]);
    const client = mockS3(zip);
    assert.deepEqual(await createHandler(client, input.s3Bucket)(input), routeSession(mvep, input));
    const bytesRead = client.requests.filter(r => r.Range)
        .reduce((sum, r) => {
            const [start, end] = r.Range.slice(6).split('-').map(Number);
            return sum + end - start + 1;
        }, 0);
    assert.ok(bytesRead < eeg.length / 2);
});

test('ZIP with missing or unsupported SessionType is rejected rather than training MI', async () => {
    for (const entries of [
        [['data.csv', '1,2,3']],
        [['metadata.json', '{}']],
        [['metadata.json', JSON.stringify({ SessionType: 'UnknownParadigm' })]]
    ]) {
        const client = mockS3(syntheticZip(entries));
        await assert.rejects(createHandler(client, input.s3Bucket)(input), /Unsupported SessionType/);
    }
});

test('reject malformed, duplicate and oversized metadata', async () => {
    for (const entries of [
        [['metadata.json', '{']],
        [['metadata.json', '[]']],
        [['metadata.json', '{}'], ['metadata.json', '{}']],
        [['metadata.json', Buffer.alloc(1024 * 1024 + 1)]]
    ]) {
        await assert.rejects(readSessionMetadata(mockS3(syntheticZip(entries)), input.s3Bucket, input.s3Key));
    }
});

test('reject a changed object and disallowed upload bucket rather than falling back to MI', async () => {
    const zip = syntheticZip([['metadata.json', JSON.stringify(mvep)]]);
    await assert.rejects(createHandler(mockS3(zip, { failRange: true }), input.s3Bucket)(input), /PreconditionFailed/);
    const client = mockS3(zip);
    await assert.rejects(createHandler(client, 'other-bucket')(input), /configured EEG upload bucket/);
    assert.equal(client.requests.length, 0);
});
