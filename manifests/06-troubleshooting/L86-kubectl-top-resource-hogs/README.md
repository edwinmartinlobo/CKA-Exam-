# Lab L86: `kubectl top` to Find Resource Hogs

**Difficulty:** 🟡 Intermediate
**Time Target:** 5 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
Quick: which pod is using the most CPU/memory in the cluster?

## Objectives
- Verify metrics-server is installed (from L42 or install now)
- Run `kubectl top nodes` — see node-level usage
- Run `kubectl top pods -A --sort-by=cpu` — find top CPU consumers cluster-wide
- Run `kubectl top pods -A --sort-by=memory`

## Constraints
- No external monitoring tools — only kubectl top

## Success Criteria
- Output sorted descending by the chosen metric
- You can identify the heaviest pod and which node it's on

## Hints (use only if stuck >5 min)
1. `kubectl top` requires metrics-server.
2. `-A` for all namespaces (alias for `--all-namespaces`).
3. Combine with `kubectl get pods -o wide` to find which node hosts a heavy pod.

## Stretch Goals
- Filter to a specific namespace: `kubectl top pods -n kube-system --sort-by=cpu`
