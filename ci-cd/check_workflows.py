"""Check routing and Batch contracts on a clean checkout, without AWS."""
import json
import re
from pathlib import Path

infra = Path(__file__).resolve().parents[1] / "infra"
template = (infra / "trainingPipelineTemplate.yaml").read_text()


def check(valid, message):
    if not valid:
        raise SystemExit(message)


def transitions(machine):
    states = machine["States"]
    check(machine["StartAt"] in states, "Missing initial state")
    for name, state in states.items():
        for route in [state, *state.get("Choices", []), *state.get("Catch", [])]:
            for key in ("Next", "Default"):
                if key in route:
                    check(route[key] in states, f"Broken transition from {name}")
        if "Iterator" in state:
            transitions(state["Iterator"])


for workflow, job in [("Processing", "SubmitMITraining"), ("Benchmark", "SubmitBenchmarkJob")]:
    path = infra / f"EEG{workflow}StateMachine.asl.json"
    raw = path.read_text()
    definition = json.loads(raw)
    transitions(definition)
    substitutions = template.split("DefinitionUri: " + path.name, 1)[1].split("      Role:", 1)[0]
    for key in set(re.findall(r"\$\{(\w+)\}", raw)):
        check(re.search(rf"^        {key}:", substitutions, re.M), f"Missing substitution {key}")
    states = definition["States"]
    if workflow == "Benchmark":
        states = states["RunBenchmarkMatrix"]["Iterator"]["States"]
    else:
        check("${MvepTrainingLambdaArn}" in raw and "${SessionRouterLambdaArn}" in raw,
              "The MVEP or routing Lambda is missing")
    task = states[job]
    check(task["Resource"].endswith(":::batch:submitJob.sync"), f"{job} must wait for Batch")
    params = task["Parameters"]
    check(params["JobQueue"] == "${BatchQueue}" and params["JobDefinition"] == "${BatchDefinition}",
          f"Unexpected Batch resources for {job}")
    check(params["Tags"]["AI4NGWorkflow"] == "${WorkflowStack}", "Missing job ownership tag")

dev = json.loads((infra / "parameters/dev.json").read_text())["Parameters"]
check(dev["Environment"] == "dev", "Dev parameters must stay isolated")
check(dev.get("UploadRuleState", "DISABLED") == "DISABLED", "Use synthetic dev inputs")
check("Default: DISABLED" in template.split("  UploadRuleState:", 1)[1].split("  MiExecutionProfile:", 1)[0],
      "Uploads must be opt-in for new stacks")
print("T1 workflow and dev configuration checks passed")
