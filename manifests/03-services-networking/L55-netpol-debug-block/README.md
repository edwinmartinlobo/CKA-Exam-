# Lab L55: Debug a Connection Failure (NetworkPolicy)

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Troubleshooting (30%)

## Scenario
An app suddenly can't reach the database. The fix is in NetworkPolicy land — but where?

## Objectives
- Set up: ns `app` with policy that blocks all egress except DNS
- Pod tries to reach `db.app.svc.cluster.local` — fails
- Diagnose: which policy, which rule, which selector?
- Fix: add a rule allowing egress to `db` pod label

## Constraints
- Don't delete the existing policy — patch it

## Success Criteria
- Initial: connection times out
- After fix: connection succeeds; existing policy still in place

## Hints (use only if stuck >5 min)
1. List all policies: `kubectl get netpol -A`.
2. Policies stack — every selecting policy must allow the traffic.
3. Use a debug pod and `wget --timeout=3` to test specific destinations.

## Stretch Goals
- Use `kubectl describe netpol` to read what each policy actually does
