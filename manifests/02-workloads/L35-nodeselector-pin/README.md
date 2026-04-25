# Lab L35: nodeSelector: Pin Pod to a Specific Node

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 5 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Simplest scheduling constraint: a pod must run on a node with a specific label.

## Objectives
- Label `cka-worker2` with `disk=ssd`
- Create pod `pinned` (nginx) with `nodeSelector: disk: ssd`
- Verify it lands on cka-worker2 only

## Constraints
- Use `kubectl label nodes`, not editing node YAML

## Success Criteria
- `kubectl get pod pinned -o wide` shows NODE = cka-worker2
- If the label is removed and pod is recreated, pod stays Pending

## Hints (use only if stuck >5 min)
1. `kubectl label nodes cka-worker2 disk=ssd`.
2. nodeSelector lives at `spec.nodeSelector` and is just key=value.
3. It's a hard requirement — no fallback if no node matches.

## Stretch Goals
- Compare to `nodeAffinity` (next lab): how is the same intent expressed?
