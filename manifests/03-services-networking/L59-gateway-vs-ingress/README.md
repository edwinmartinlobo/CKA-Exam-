# Lab L59: Gateway API vs Ingress: Same Use Case, Compare

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Build the same multi-path setup with both APIs side by side. Understand what Gateway gives you that Ingress doesn't.

## Objectives
- Reuse the L49 Ingress (path-based routing app1/app2)
- Build the equivalent with Gateway + HTTPRoute (one HTTPRoute per app)
- Document differences in `notes.md`: separation of roles, expressiveness, multi-protocol

## Constraints
- Both must coexist and route to their respective backends

## Success Criteria
- Both /app1 paths (Ingress and HTTPRoute) return the same backend response
- `notes.md` lists at least 3 differences between the two APIs

## Hints (use only if stuck >5 min)
1. Gateway API has separate roles: infra (GatewayClass), app dev (Gateway), routing (HTTPRoute).
2. Ingress is one resource for everything — simpler but less expressive.
3. Gateway API supports TCP/UDP/TLS routes; Ingress is HTTP(S) only.

## Stretch Goals
- Try a feature only Gateway API supports: traffic splitting (`backendRefs.weight`)
