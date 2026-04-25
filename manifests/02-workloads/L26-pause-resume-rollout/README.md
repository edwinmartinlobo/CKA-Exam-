# Lab L26: Pause Mid-Rollout, Change Strategy, Resume

**Difficulty:** 🟢 Foundational
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Canary-style: push a change, pause, observe, then either rollback or resume.

## Objectives
- Trigger an update on `web` to `nginx:1.27` then immediately `kubectl rollout pause deploy/web`
- While paused: change an env var or label, change `maxSurge`
- Resume with `kubectl rollout resume deploy/web` — observe one-shot rollout incorporates all paused changes

## Constraints
- Verify status shows 'paused' before making changes

## Success Criteria
- `kubectl rollout status deploy/web` reports paused state
- After resume: all changes applied in a single rollout

## Hints (use only if stuck >5 min)
1. `kubectl rollout pause` only affects new rollouts — current pods keep running.
2. Multiple edits while paused queue up.
3. Resume creates exactly one new RS containing all queued changes.

## Stretch Goals
- Inspect the RS history to verify only one new RS was created despite multiple edits
