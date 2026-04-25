# Lab L61: hostPath Volume — and Why It's Bad in Production

**Difficulty:** 🟢 Foundational
**Time Target:** 5 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 04-storage
**CKA Domain:** Storage (10%)

## Scenario
hostPath mounts a directory from the node into the pod. Powerful and dangerous — useful for exam questions on understanding volumes.

## Objectives
- Create pod `host-mount` with a `hostPath` volume at `/var/log` (read-only) on cka-worker (use nodeSelector)
- From inside the pod, list `/host-logs` and read a file
- In `notes.md`: write 3 reasons hostPath is dangerous in production

## Constraints
- readOnly: true to demonstrate restricting risk

## Success Criteria
- Pod runs and can read host files
- notes.md lists at least 3 risks (security, portability, scheduling fragility)

## Hints (use only if stuck >5 min)
1. `hostPath.path` is the path on the node, `hostPath.type: Directory` for safety.
2. Without nodeSelector, you don't know which node's filesystem you're reading.
3. PSA (Pod Security Admission) in `restricted` mode forbids hostPath entirely.

## Stretch Goals
- Try mounting `/var/run/docker.sock` — recognize this as the classic container escape pattern
