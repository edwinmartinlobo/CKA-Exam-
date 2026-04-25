# Lab L05: Resource Requests/Limits and OOMKilled

**Difficulty:** 🟢 Foundational
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 01-pods
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
An app needs guaranteed CPU/memory. You must size it correctly — and observe what happens when it exceeds the memory limit.

## Objectives
- Create pod `mem-hog` (image `polinux/stress`) in ns `default` with requests `cpu=100m, memory=64Mi` and limits `cpu=200m, memory=128Mi`
- Container args: `--vm 1 --vm-bytes 200M --vm-hang 1` (will exceed the 128Mi limit)
- Observe the pod transitioning to `OOMKilled` then `CrashLoopBackOff`
- Fix it by raising the limit to `256Mi` (edit, don't recreate)

## Constraints
- Use `kubectl edit` for the fix, not delete+recreate

## Success Criteria
- `kubectl get pod mem-hog -o jsonpath='{.status.containerStatuses[0].lastState.terminated.reason}'` prints `OOMKilled` before fix
- After fix, pod stays `Running` and `kubectl describe pod mem-hog` shows no recent OOM events

## Hints (use only if stuck >5 min)
1. Generate the YAML with `$do`, then add `resources:` under the container spec.
2. `kubectl edit pod` triggers a recreate-via-API for many fields; for resources you may need `kubectl replace --force` or use a deploy.
3. Tip: practice this on a Deployment so `edit` triggers a clean rolling update.

## Stretch Goals
- Add a `livenessProbe` and watch the restart counter increment instead of OOMKilled
