# Lab L47: ExternalName Service

**Difficulty:** 🟢 Foundational
**Time Target:** 5 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Map a cluster-internal service name to an external DNS name (e.g., a managed DB) so apps don't hardcode the external hostname.

## Objectives
- Create service `external-db` (type ExternalName) pointing to `example.com`
- From a pod: `nslookup external-db.default.svc.cluster.local` returns a CNAME to example.com

## Constraints
- Don't use port mapping — ExternalName is DNS only

## Success Criteria
- `kubectl get svc external-db` shows TYPE=ExternalName, EXTERNAL-IP=example.com
- From a pod, DNS resolution returns example.com's address chain

## Hints (use only if stuck >5 min)
1. Spec: `type: ExternalName, externalName: example.com`.
2. No selector, no endpoints — pure DNS rewrite.
3. Useful for migrations: app talks to `external-db`, you swap the underlying ExternalName.

## Stretch Goals
- Replace ExternalName with a ClusterIP service backed by an in-cluster pod and observe transparent migration
