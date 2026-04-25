# Lab L44: NodePort Service: External Access

**Difficulty:** 🟢 Foundational
**Time Target:** 6 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Expose a service on every node's IP at a static port. Common for dev/test access without a cloud LB.

## Objectives
- Convert `web` (from L43) or create new with type NodePort, nodePort=30080
- Reach the service via `curl http://<any-node-ip>:30080`
- On kind: get the node's exposed port via `docker port cka-control-plane` or `cka-worker`

## Constraints
- nodePort must be in valid range 30000–32767

## Success Criteria
- `kubectl get svc web` shows TYPE=NodePort, PORT(S)=80:30080/TCP
- curl returns nginx HTML

## Hints (use only if stuck >5 min)
1. On kind, the node's port isn't auto-forwarded to host unless declared in `extraPortMappings`. You may need to `kubectl port-forward` instead.
2. Each node listens on the nodePort and forwards to a backing pod via kube-proxy.
3. `kubectl describe svc web` shows endpoints.

## Stretch Goals
- Curl the same nodePort from inside a pod (using a node IP) and observe local-vs-remote routing
