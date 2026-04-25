# Lab L60: emptyDir Volume Shared Between Containers

**Difficulty:** 🟢 Foundational
**Time Target:** 5 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 04-storage
**CKA Domain:** Storage (10%)

## Scenario
Simplest volume type: ephemeral, lifecycle bound to the pod, shared across containers in the pod.

## Objectives
- Create pod `share` with two containers and one `emptyDir` volume mounted at `/data` in both
- Container A writes a timestamp to `/data/ts.log` every 5s
- Container B `tail -f`s the same file

## Constraints
- Use one pod, two containers — not two pods

## Success Criteria
- `kubectl logs share -c reader` streams timestamps written by writer
- Deleting the pod loses all data (emptyDir is ephemeral)

## Hints (use only if stuck >5 min)
1. `spec.volumes: [{ name: data, emptyDir: {} }]`.
2. Both containers reference the same volume name in their `volumeMounts`.
3. `emptyDir.medium: Memory` makes it a tmpfs (RAM-backed).

## Stretch Goals
- Set `emptyDir.sizeLimit: 100Mi` and write more — observe pod eviction
