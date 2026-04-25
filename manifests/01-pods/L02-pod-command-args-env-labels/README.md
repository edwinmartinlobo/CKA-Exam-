# Lab L02: Pod with Custom Command, Args, Env, and Labels (Imperative)

**Difficulty:** 🟢 Foundational
**Time Target:** 5 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 01-pods
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
A teammate asks for a one-off `busybox` pod that runs a specific command on startup with env vars set, all from a single kubectl invocation.

## Objectives
- Run a pod named `probe` (image `busybox:1.36`) in namespace `default`
- Override the command to `sh -c 'echo $GREETING; sleep 3600'`
- Inject env var `GREETING=hello-cka` and label `purpose=debug`

## Constraints
- Single imperative command — no `apply -f`
- Pod must keep running, not exit immediately

## Success Criteria
- `kubectl logs probe` prints `hello-cka`
- `kubectl get pod probe -L purpose` shows `purpose=debug`

## Hints (use only if stuck >5 min)
1. `kubectl run` accepts `--env`, `--labels`, and `--`/`--command`.
2. After `--` everything is command/args; before `--` are flags.
3. Pattern: `kubectl run probe --image=busybox:1.36 --env=GREETING=hello-cka --labels=purpose=debug --command -- sh -c 'echo $GREETING; sleep 3600'`

## Stretch Goals
- Use `$do` to capture this as YAML and inspect the env+labels
