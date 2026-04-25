# Lab L34: Taint a Node + Pod Toleration

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Reserve a node for specialized workloads using a taint; only pods with a matching toleration may schedule there.

## Objectives
- Taint `cka-worker` with `dedicated=gpu:NoSchedule`
- Create pod `nope` (no toleration) — verify it does NOT land on cka-worker
- Create pod `yep` with toleration matching the taint — verify it CAN land there (use nodeSelector or nodeName to force the test)

## Constraints
- Don't taint the control-plane (already tainted differently)

## Success Criteria
- `kubectl get pods -o wide` shows `nope` on cka-worker2 (or any non-tainted node)
- Tolerated pod `yep` schedules anywhere including cka-worker

## Hints (use only if stuck >5 min)
1. `kubectl taint nodes cka-worker dedicated=gpu:NoSchedule`.
2. Toleration spec: `key, operator, value, effect`.
3. To remove: `kubectl taint nodes cka-worker dedicated=gpu:NoSchedule-`.

## Stretch Goals
- Try `NoExecute` and observe an existing pod evicted
