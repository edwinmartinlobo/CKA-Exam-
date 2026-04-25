# Lab L46: Headless Service for StatefulSet, Verify DNS

**Difficulty:** 🟢 Foundational
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
StatefulSet pods need stable per-pod DNS — headless services (clusterIP=None) provide that.

## Objectives
- Reuse the StatefulSet from L28 OR build a new headless `db` Service + `db` StatefulSet (3 replicas)
- From a debug pod: `nslookup db.default.svc.cluster.local` → returns ALL 3 pod IPs
- `nslookup db-0.db.default.svc.cluster.local` → returns pod 0's IP only

## Constraints
- Service must have `clusterIP: None`

## Success Criteria
- Headless service has no CLUSTER-IP
- Per-pod DNS records exist: `db-0.db`, `db-1.db`, `db-2.db`

## Hints (use only if stuck >5 min)
1. Without `serviceName` matching the headless Service in the StatefulSet, per-pod DNS won't be created.
2. `kubectl get svc db -o yaml | grep clusterIP` should show None.
3. Use `dnsutils` image (`registry.k8s.io/e2e-test-images/jessie-dnsutils`) for nslookup.

## Stretch Goals
- Inspect the SRV records: `dig SRV _http._tcp.db.default.svc.cluster.local` from inside a pod
