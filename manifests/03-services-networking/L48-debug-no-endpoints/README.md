# Lab L48: Debug "Service Exists But No Endpoints"

**Difficulty:** 🟢 Foundational
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
The classic K8s networking bug: service has no endpoints because selector doesn't match labels.

## Objectives
- Create deployment `app` with label `app=app-v2`
- Create service `app` with selector `app: app` (intentionally wrong)
- Diagnose why the service has no endpoints
- Fix by either updating the selector or relabeling the pods

## Constraints
- No deletion+recreate from scratch — fix in place

## Success Criteria
- Initially: `kubectl get endpoints app` shows ENDPOINTS=<none>
- After fix: endpoints lists pod IPs, curl-ing the service works

## Hints (use only if stuck >5 min)
1. `kubectl get pods --show-labels` and `kubectl get svc app -o yaml | grep -A2 selector` — compare them.
2. Service selector and pod labels must intersect.
3. Endpoints are continuously reconciled — fix and re-check immediately.

## Stretch Goals
- Use `kubectl get endpointslices` (the newer API) and observe the same data
