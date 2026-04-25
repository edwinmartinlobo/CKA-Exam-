# Lab L85: Aggregate Logs from a Whole Namespace

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
Quick log triage: read all logs in a namespace at once, filter by label.

## Objectives
- Deploy 3 pods in ns `obs` with labels `app=svc-a, app=svc-b, app=svc-c` (one each)
- Use `kubectl logs -n obs -l app=svc-a` to see only one app's logs
- Use `kubectl logs -n obs --selector app --tail=20 --max-log-requests=20` to see all logs
- Filter pod names matching a pattern via `for p in $(kubectl get po -n obs -o name); do kubectl logs $p -n obs; done`

## Constraints
- No external log aggregation — pure kubectl

## Success Criteria
- You can isolate logs from one labeled app
- You can see all logs across the namespace in one command

## Hints (use only if stuck >5 min)
1. `kubectl logs -l <selector>` aggregates if multiple pods match (limited to N pods via `--max-log-requests`).
2. `-f` to follow.
3. `--since=10m` for time windows.

## Stretch Goals
- Pipe `kubectl logs` to `grep` to find pods that emitted a specific error string
