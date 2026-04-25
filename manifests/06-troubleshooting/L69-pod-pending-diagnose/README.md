# Lab L69: Pod Stuck Pending — Diagnose Cause

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
A pod won't schedule. Could be resources, taints, PVC not bound, or scheduler issues. Walk the diagnosis tree.

## Objectives
- Set up a Pending pod from one of these failures (pick one):
-   (a) requests too high
-   (b) nodeSelector with no matching node
-   (c) PVC referencing a non-existent SC
- Diagnose using `kubectl describe pod` events
- Fix the root cause

## Constraints
- Identify the cause from events, not from prior knowledge of what you set up

## Success Criteria
- You can name the failure category from `Events:` output alone
- Fix brings the pod to Running

## Hints (use only if stuck >5 min)
1. `kubectl describe pod <name>` Events section is your primary signal.
2. FailedScheduling vs FailedAttachVolume vs Unschedulable have different fixes.
3. `kubectl get events --sort-by=.lastTimestamp -A | tail` for cluster-wide context.

## Stretch Goals
- Set up all three failure modes simultaneously and disambiguate
