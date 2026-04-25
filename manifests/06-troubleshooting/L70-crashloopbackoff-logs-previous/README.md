# Lab L70: CrashLoopBackOff: Logs of the Crashed Container

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
A pod crashes repeatedly. The current container is gone — but you can still get its logs.

## Objectives
- Run a pod that exits 1 immediately (`busybox` running `false` or with a config error)
- Verify it's in CrashLoopBackOff
- Read the previous container's logs to find the error

## Constraints
- Don't recreate the pod — diagnose what's already there

## Success Criteria
- `kubectl logs <pod>` may show running container's stdout (last attempt)
- `kubectl logs <pod> --previous` shows the prior crashed container's stdout
- Restart count is increasing in `kubectl get pod`

## Hints (use only if stuck >5 min)
1. Each restart is a new container; logs from prior container only via `--previous`.
2. Crash-loop backoff means kubelet is intentionally delaying restarts (exponential backoff up to 5 min).
3. Combine with `kubectl describe pod` events for restart reason.

## Stretch Goals
- Use `kubectl debug` to attach an ephemeral debug container to inspect the live pod state
