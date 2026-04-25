# Lab L77: Ingress Returns 503 — Backend or Ingress?

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
An Ingress URL returns 503. Could be: backend service has no endpoints, ingress class wrong, controller missing, etc.

## Objectives
- Set up an Ingress where the backend service refers to a non-existent or empty-endpoints service
- Curl returns 503
- Walk the diagnosis: ingress class? controller running? backend service exists? backing pods?
- Fix and verify 200

## Constraints
- Diagnose top-down: ingress → service → pods

## Success Criteria
- 503 reproduced
- After fix: 200 with expected body

## Hints (use only if stuck >5 min)
1. `kubectl describe ingress <name>` shows the rules and any controller-set events.
2. `kubectl logs -n ingress-nginx <controller-pod>` shows backend errors.
3. Verify each layer: `curl service-internally`, `kubectl get endpoints svc`, `kubectl get pods -l <selector>`.

## Stretch Goals
- Misconfigure the `pathType` and observe how nginx-ingress responds
