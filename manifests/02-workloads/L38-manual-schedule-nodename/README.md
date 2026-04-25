# Lab L38: Manual Scheduling with `nodeName`

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 5 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Bypass the scheduler entirely. Useful when scheduler is broken and you need a pod NOW.

## Objectives
- Create pod `manual` (nginx) with `spec.nodeName: cka-worker` — kubelet on cka-worker picks it up directly
- Verify the pod runs there without scheduler involvement

## Constraints
- Don't use nodeSelector or affinity — only nodeName

## Success Criteria
- `kubectl get pod manual -o wide` shows NODE = cka-worker, even if `kube-scheduler` were down
- `kubectl describe pod manual` shows no `Scheduled` event from kube-scheduler

## Hints (use only if stuck >5 min)
1. nodeName takes precedence over scheduler logic; it's how static pods work too.
2. If the named node is invalid, the pod stays in Pending forever (no rescheduling).
3. This is the hack-mode for the next lab.

## Stretch Goals
- Set nodeName to a non-existent node and watch the pod hang in Pending
