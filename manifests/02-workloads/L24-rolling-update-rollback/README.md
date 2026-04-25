# Lab L24: Rolling Update + Rollback

**Difficulty:** 🟢 Foundational
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Push a new version, realize it's broken, roll back. Real-world muscle memory.

## Objectives
- Starting from L23's `web` (image nginx:1.25), update to `nginx:1.27`
- Inspect rollout status and history
- Roll back to the previous revision

## Constraints
- No deletion+recreate

## Success Criteria
- After update: pods running 1.27 (`kubectl describe deploy web | grep Image`)
- After rollback: pods back to 1.25
- `kubectl rollout history deploy/web` shows ≥2 revisions

## Hints (use only if stuck >5 min)
1. `kubectl set image deploy/web nginx=nginx:1.27`.
2. `kubectl rollout status deploy/web`.
3. `kubectl rollout undo deploy/web` rolls back to previous revision; `--to-revision=N` is explicit.

## Stretch Goals
- Use `kubectl rollout history --revision=N` to see the diff
