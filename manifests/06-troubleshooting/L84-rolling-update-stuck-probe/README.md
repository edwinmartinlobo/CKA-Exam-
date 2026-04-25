# Lab L84: Stuck Rolling Update — Failed Readiness Probe

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
A rollout is stuck. New pods aren't ready. The readiness probe is failing.

## Objectives
- Set up a deployment with a `readinessProbe` pointing to a non-existent path (`/healthz`)
- Trigger a rollout — verify it stalls (rolloutHistory shows progressing)
- Diagnose: `kubectl describe pod` shows readiness probe failures
- Fix the probe path and let the rollout complete

## Constraints
- Don't bypass the probe — fix the underlying mismatch

## Success Criteria
- Initial: rollout doesn't progress for 5+ minutes
- After fix: pods become Ready and rollout completes

## Hints (use only if stuck >5 min)
1. `kubectl rollout status deploy <name>` shows whether it's progressing.
2. `kubectl describe pod` shows probe failures in Events.
3. `progressDeadlineSeconds` controls when a stuck rollout is marked failed (default 600s).

## Stretch Goals
- Use a `startupProbe` to give a slow-booting app more grace before liveness/readiness kick in
