# Lab L29: Job: Run-to-Completion with Retries

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Batch processing: a one-shot computation that should retry on failure but eventually give up.

## Objectives
- Create Job `pi-calc` (image `perl:5.34`) that runs `perl -Mbignum=bpi -wle 'print bpi(200)'`
- Set `backoffLimit: 4` and `activeDeadlineSeconds: 60`
- Verify it completes successfully and the pod stays in Completed state

## Constraints
- Don't use `restartPolicy: Always` — invalid for Jobs

## Success Criteria
- `kubectl get job pi-calc` shows COMPLETIONS 1/1
- `kubectl logs job/pi-calc` prints the value of pi to 200 digits

## Hints (use only if stuck >5 min)
1. Pod's `restartPolicy` must be `OnFailure` or `Never` for Jobs.
2. `backoffLimit` is the number of retries before the Job fails.
3. `activeDeadlineSeconds` is a hard timeout, regardless of retries.

## Stretch Goals
- Run the Job with `parallelism: 3, completions: 6` and observe parallel pods
