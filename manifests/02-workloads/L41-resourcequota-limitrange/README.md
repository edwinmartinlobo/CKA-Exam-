# Lab L41: ResourceQuota and LimitRange

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Cap CPU/memory consumption per namespace; force every pod to declare requests.

## Objectives
- Create ns `quota-demo`
- ResourceQuota `q1`: `requests.cpu=1, requests.memory=1Gi, limits.cpu=2, limits.memory=2Gi, pods=5`
- LimitRange `lr1`: default request `cpu=100m, memory=128Mi` for containers
- Create a pod without resource specs — verify it picks up defaults from LimitRange
- Try to create a 6th pod — verify quota rejects it

## Constraints
- All work in `quota-demo` namespace

## Success Criteria
- `kubectl describe quota q1 -n quota-demo` shows current usage near limits
- `kubectl describe pod <name> -n quota-demo` shows requests=100m/128Mi from LimitRange defaults
- 6th pod fails with `forbidden: exceeded quota`

## Hints (use only if stuck >5 min)
1. ResourceQuota counts at the namespace level; LimitRange sets defaults per pod.
2. If a quota requires `requests.cpu`, every pod must declare it (or LimitRange supplies it).
3. Quotas can also count objects: pods, services, configmaps, etc.

## Stretch Goals
- Add `priorityClass` scoping so high-priority pods bypass quota
