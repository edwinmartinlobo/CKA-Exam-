# Lab L74: Service Unreachable — No Endpoints

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
Pod-to-pod traffic is failing. Service exists but endpoints are empty. Find the cause.

## Objectives
- Set up: pod with label `app: web-v2`, service selector `app: web` (mismatch)
- Diagnose using `kubectl get endpoints` and label inspection
- Fix the selector OR the labels
- Verify endpoints populate and traffic flows

## Constraints
- Don't recreate from scratch — patch in place

## Success Criteria
- Initial: ENDPOINTS column is empty
- After fix: ENDPOINTS lists pod IPs and curl works

## Hints (use only if stuck >5 min)
1. `kubectl get endpoints <svc>` (or `endpointslices`) is the truth source.
2. The `selector` field lives in the Service spec; pod labels in the pod metadata.
3. Patch: `kubectl patch svc web -p '{"spec":{"selector":{"app":"web-v2"}}}'`.

## Stretch Goals
- Use `kubectl get endpointslices -l kubernetes.io/service-name=<svc>` for the modern API
