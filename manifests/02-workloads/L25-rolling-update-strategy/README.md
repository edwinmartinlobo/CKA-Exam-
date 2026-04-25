# Lab L25: Custom Rolling Update Strategy (maxSurge/maxUnavailable)

**Difficulty:** 🟢 Foundational
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Tune how aggressively a rollout proceeds. Required when you have strict capacity or availability constraints.

## Objectives
- Edit `web` to set `strategy.rollingUpdate: maxSurge=2, maxUnavailable=0` (zero-downtime, faster)
- Trigger a rollout (image change) and watch how pod count behaves with `kubectl get pods -l app=web -w`
- Switch to `maxSurge=0, maxUnavailable=1` and observe the difference

## Constraints
- Use `kubectl edit` for the strategy change

## Success Criteria
- Pod count never drops below desired during first rollout (zero unavailable)
- Pod count never exceeds desired during second rollout (no surge)

## Hints (use only if stuck >5 min)
1. Strategy lives at `spec.strategy.rollingUpdate`.
2. Both fields accept percentages or integers.
3. `maxSurge=0, maxUnavailable=0` is invalid — rollout would deadlock.

## Stretch Goals
- Set `strategy.type=Recreate` and observe the brief outage
