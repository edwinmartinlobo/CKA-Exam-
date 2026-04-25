# Lab L37: podAntiAffinity: Spread Replicas Across Nodes

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
A 3-replica deployment should never have two replicas on the same node (HA requirement).

## Objectives
- Create deployment `spread` with 3 replicas, label `app=spread`
- Add `podAntiAffinity` requiring no two pods of `app=spread` on the same node (topologyKey: `kubernetes.io/hostname`)
- Verify each replica lands on a distinct node

## Constraints
- With 2 workers + 1 cp, you may need to tolerate the cp taint OR scale to 2 replicas to fit

## Success Criteria
- `kubectl get pods -o wide -l app=spread` shows distinct NODE per pod
- Scaling to 4 replicas leaves the 4th in Pending (no fourth node)

## Hints (use only if stuck >5 min)
1. `requiredDuringSchedulingIgnoredDuringExecution` with `labelSelector` matching its own pods.
2. topologyKey: `kubernetes.io/hostname` for per-node spread; `topology.kubernetes.io/zone` for per-zone.
3. `preferred...` if you want best-effort spread.

## Stretch Goals
- Use `topologySpreadConstraints` (newer, preferred) for the same effect
