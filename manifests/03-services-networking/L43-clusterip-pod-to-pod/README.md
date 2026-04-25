# Lab L43: ClusterIP Service: Pod-to-Pod Communication

**Difficulty:** 🟢 Foundational
**Time Target:** 6 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Internal service discovery: one pod calls another via the cluster DNS name of a Service.

## Objectives
- Create deployment `web` (nginx, 2 replicas)
- Expose as ClusterIP service `web` on port 80
- Run a `busybox` pod and `wget -qO- http://web.default.svc.cluster.local` from it

## Constraints
- No NodePort, no LoadBalancer — internal only

## Success Criteria
- `kubectl get svc web` shows TYPE=ClusterIP, ENDPOINTS lists 2 pod IPs
- wget from busybox returns nginx welcome page HTML

## Hints (use only if stuck >5 min)
1. `kubectl expose deploy web --port=80 --target-port=80`.
2. DNS form: `<svc>.<ns>.svc.cluster.local`.
3. `kubectl get endpoints web` (or `endpointslices`) shows backing pods.

## Stretch Goals
- Compare DNS resolution from a pod vs. from your laptop (won't resolve from outside)
