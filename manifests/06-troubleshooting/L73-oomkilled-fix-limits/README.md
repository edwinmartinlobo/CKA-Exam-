# Lab L73: OOMKilled — Diagnose and Fix Limits

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
A pod gets OOMKilled. Decide: bump the limit, or fix the app's memory leak?

## Objectives
- Reproduce: pod with mem limit 50Mi running an app that allocates 100Mi
- Verify OOMKilled in `kubectl describe pod` (lastState.terminated.reason)
- Fix by raising the limit (and adding a request)

## Constraints
- Diagnose from kubectl output before adjusting

## Success Criteria
- lastState.terminated.reason = OOMKilled before fix
- After fix: stays Running

## Hints (use only if stuck >5 min)
1. `kubectl get pod <name> -o jsonpath='{.status.containerStatuses[0].lastState.terminated.reason}'`.
2. Always set requests too — limits without requests is a footgun.
3. OOMKilled is signal 9 from the kernel; the app has no chance to clean up.

## Stretch Goals
- Add a `livenessProbe` that fails when memory usage approaches limit, observe restart-before-OOM behavior
