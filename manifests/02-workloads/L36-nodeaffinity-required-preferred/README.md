# Lab L36: nodeAffinity: Required vs Preferred

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
More expressive than nodeSelector: required (hard) vs preferred (soft) scheduling preferences.

## Objectives
- Label `cka-worker` with `zone=a`, `cka-worker2` with `zone=b`
- Pod 1 (`hard`): requires `zone in [a]` — must land on cka-worker
- Pod 2 (`soft`): prefers `zone=b` (weight 100) — should land on cka-worker2 if free

## Constraints
- No nodeSelector — use nodeAffinity exclusively

## Success Criteria
- `hard` pod on cka-worker; if you remove the label, it goes Pending
- `soft` pod on cka-worker2 (preferred); if cka-worker2 is unschedulable, it lands elsewhere

## Hints (use only if stuck >5 min)
1. `requiredDuringSchedulingIgnoredDuringExecution` — required
2. `preferredDuringSchedulingIgnoredDuringExecution` — preferred (with weight 1–100)
3. Operators: In, NotIn, Exists, DoesNotExist, Gt, Lt

## Stretch Goals
- Combine with podAntiAffinity to spread + prefer in one spec
