# Lab L83: HPA Not Scaling — metrics-server / Requests / Thresholds

**Difficulty:** 🟡 Intermediate
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
HPA exists but scale doesn't change. Three common causes: no metrics-server, missing CPU requests on pods, thresholds wrong.

## Objectives
- Verify metrics-server is up: `kubectl top nodes` works
- Check the deployment's pods have CPU requests set (HPA needs requests to compute %)
- Inspect HPA: `kubectl describe hpa` shows current/target metrics or 'unknown'
- Fix the failing dimension

## Constraints
- Identify which of the three causes is failing before fixing

## Success Criteria
- HPA shows current CPU% and not 'unknown'
- Under load: REPLICAS increases

## Hints (use only if stuck >5 min)
1. If `kubectl top` doesn't work: metrics-server is missing or broken.
2. If `kubectl describe hpa` shows `unable to fetch metrics`: pods don't have requests.
3. Cooldown periods: HPA waits 5min for scale-down by default.

## Stretch Goals
- Use `kubectl get --raw '/apis/metrics.k8s.io/v1beta1/pods'` to verify metrics-server output directly
