# Lab L40: Resource Requests Cause Scheduling Failure

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Requests are reservations. If no node has enough, the pod stays Pending.

## Objectives
- Create a pod requesting `cpu=10, memory=10Gi` — beyond any single node's capacity
- Inspect events: `FailedScheduling` reason and unschedulable predicates
- Lower the request to schedulable; verify it runs

## Constraints
- Don't lower the request via `kubectl edit` on the pod (immutable) — recreate

## Success Criteria
- `kubectl describe pod <name>` shows event `FailedScheduling: 0/3 nodes are available`
- After recreate with lower requests: pod Running

## Hints (use only if stuck >5 min)
1. `kubectl describe pod` is your primary debug tool here — check Events.
2. `kubectl describe nodes | grep -A5 Allocatable` shows what each node can offer.
3. Pod resource fields are immutable; only Deployments give you `kubectl edit` for free.

## Stretch Goals
- Drain one node and watch a fitting pod re-pend
