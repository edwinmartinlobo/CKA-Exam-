# Lab L30: CronJob: Schedule + History Caps

**Difficulty:** 🟡 Intermediate
**Time Target:** 6 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
A cleanup job that runs every 2 minutes. Limit how many old runs are retained to keep etcd uncluttered.

## Objectives
- Create CronJob `heartbeat` (image `busybox:1.36`) running `echo $(date)` every 2 minutes
- Set `successfulJobsHistoryLimit: 3` and `failedJobsHistoryLimit: 1`
- Wait for 4 runs and verify only the last 3 successful Jobs are kept

## Constraints
- Schedule format must be standard cron syntax

## Success Criteria
- `kubectl get jobs` shows ≤3 jobs after several runs
- `kubectl get cronjob heartbeat` shows LAST SCHEDULE timestamp

## Hints (use only if stuck >5 min)
1. Schedule: `*/2 * * * *`.
2. `startingDeadlineSeconds` controls how late a missed run can still execute.
3. Imperative: `kubectl create cronjob heartbeat --image=busybox:1.36 --schedule='*/2 * * * *' -- echo hi`.

## Stretch Goals
- Add `concurrencyPolicy: Forbid` and observe behavior when jobs overlap
