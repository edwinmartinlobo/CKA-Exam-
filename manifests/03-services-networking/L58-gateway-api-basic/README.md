# Lab L58: Gateway API: Gateway + HTTPRoute

**Difficulty:** 🟡 Intermediate
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Gateway API is the modern, role-oriented replacement for Ingress. Current CKA curriculum touches it.

## Objectives
- Install Gateway API CRDs (`kubectl apply -k 'github.com/kubernetes-sigs/gateway-api/config/crd/standard?ref=v1.2.0'`)
- Install a controller (e.g., nginx-gateway-fabric or Istio gateway)
- Create a `GatewayClass`, a `Gateway` listening on port 80, and an `HTTPRoute` pointing to a backend Service
- Curl through the Gateway and verify routing

## Constraints
- Use Gateway API resources, not legacy Ingress

## Success Criteria
- `kubectl get gateway` shows PROGRAMMED=True
- `kubectl get httproute` shows accepted
- Curl returns the backend's response

## Hints (use only if stuck >5 min)
1. Three resources: GatewayClass (cluster), Gateway (per-app entry point), HTTPRoute (routing rules).
2. The controller you install determines the GatewayClass name (e.g., `nginx`, `istio`).
3. HTTPRoute.spec.parentRefs points to the Gateway.

## Stretch Goals
- Add path-based routing in the HTTPRoute
