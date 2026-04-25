# Lab L57: Custom DNS Entry via CoreDNS ConfigMap

**Difficulty:** 🟡 Intermediate
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Inject a static `legacy.local` → `10.0.0.1` mapping cluster-wide.

## Objectives
- Edit the CoreDNS ConfigMap to add a `hosts` plugin block with `10.0.0.1 legacy.local`
- Restart CoreDNS pods (`kubectl rollout restart deploy coredns -n kube-system`)
- From a pod: `nslookup legacy.local` returns 10.0.0.1

## Constraints
- Don't break the existing Corefile — append, don't overwrite

## Success Criteria
- Lookup of `legacy.local` from a pod returns 10.0.0.1
- Existing service-name lookups still work

## Hints (use only if stuck >5 min)
1. Hosts plugin syntax: `hosts { 10.0.0.1 legacy.local; fallthrough }` so unknown queries fall through to other plugins.
2. ConfigMap update doesn't auto-reload CoreDNS — restart the deployment.
3. Validate Corefile syntax before applying — a bad config crashes CoreDNS.

## Stretch Goals
- Add a `rewrite` plugin to alias one service name to another
