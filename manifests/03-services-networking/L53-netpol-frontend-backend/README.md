# Lab L53: NetworkPolicy: Frontend → Backend Only

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Apply zero-trust segmentation: only frontend pods may reach backend.

## Objectives
- ns `app`: 3 pods labeled `tier=frontend`, 3 pods labeled `tier=backend`, 1 pod labeled `tier=other`
- NetworkPolicy: backend accepts ingress from `tier=frontend` only
- Verify frontend → backend works; other → backend fails

## Constraints
- No allow-all rules — be specific

## Success Criteria
- frontend → backend: 200 OK
- other → backend: timeout
- frontend → frontend (no policy): still works

## Hints (use only if stuck >5 min)
1. policyTypes: [Ingress] limits the policy to ingress only (egress unrestricted).
2. from.podSelector matches namespaced pods by label.
3. Multiple `from` items in one rule are OR'd; multiple `ingress` rules are also OR'd.

## Stretch Goals
- Restrict to a specific port (e.g., backend listens on 8080) and verify other ports are blocked even from frontend
