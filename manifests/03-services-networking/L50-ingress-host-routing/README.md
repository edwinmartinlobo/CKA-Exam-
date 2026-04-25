# Lab L50: Host-Based Ingress Routing

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Same ingress IP, different hostnames route to different backends.

## Objectives
- Add hosts `app1.local` and `app2.local` to `/etc/hosts` pointing to 127.0.0.1
- Create Ingress with two rules: `host: app1.local → app1`, `host: app2.local → app2`
- Curl with `--resolve` or via /etc/hosts and verify routing

## Constraints
- No path-based routing — host headers only

## Success Criteria
- `curl --resolve app1.local:80:127.0.0.1 http://app1.local/` returns app1's response
- Same for app2.local

## Hints (use only if stuck >5 min)
1. Ingress rule structure: each entry has `host` and `http.paths`.
2. TLS: separate `tls:` block (next lab).
3. /etc/hosts edit needs sudo; or use `curl --resolve` to skip it.

## Stretch Goals
- Add a wildcard rule `*.local` as a default backend
