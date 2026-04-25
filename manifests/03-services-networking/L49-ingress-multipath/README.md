# Lab L49: nginx-ingress: Two Services on Different Paths

**Difficulty:** 🟡 Intermediate
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
One ingress controller, multiple backends — path-based routing.

## Objectives
- Install ingress-nginx tuned for kind (`kind.sigs.k8s.io/examples/ingress/deploy-ingress-nginx.yaml`)
- Deploy two apps: `app1` and `app2`, expose as ClusterIP services
- Create one Ingress with `/app1 → app1`, `/app2 → app2`
- Curl `http://localhost/app1` and `http://localhost/app2` and verify different responses

## Constraints
- One Ingress object, two paths

## Success Criteria
- `kubectl get ingress` shows ADDRESS populated
- Each path returns a distinct response

## Hints (use only if stuck >5 min)
1. Use `pathType: Prefix` (not Exact, for kubectl portability).
2. If you don't see the controller's pod Ready, you're routing to nothing — check `kubectl get pods -n ingress-nginx`.
3. kind's ingress-ready node label puts the controller on cp1 where ports 80/443 are exposed.

## Stretch Goals
- Add `nginx.ingress.kubernetes.io/rewrite-target: /` annotation for clean URLs
