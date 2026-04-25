# Lab L54: NetworkPolicy: Egress to External CIDR

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
A pod must call a specific external API but otherwise be locked down.

## Objectives
- Create pod `caller` in ns `prod`
- NetworkPolicy: egress allowed only to CIDR `8.8.8.8/32` on port 53 (DNS) and `1.1.1.1/32` on port 443
- Verify pod can reach 1.1.1.1:443 but not 9.9.9.9:443

## Constraints
- Default-deny egress for all other destinations

## Success Criteria
- wget to 1.1.1.1 succeeds
- wget to 9.9.9.9 times out
- DNS resolution still works (port 53 to 8.8.8.8 allowed)

## Hints (use only if stuck >5 min)
1. egress `to:` accepts `ipBlock: { cidr: 8.8.8.8/32 }`.
2. DNS over UDP/TCP port 53 — most apps just need TCP 53 in modern resolvers (or UDP).
3. Test from inside the pod: `wget --timeout=3 -qO- https://1.1.1.1`.

## Stretch Goals
- Block 10.0.0.0/8 internal traffic with `except:` while allowing the external IPs
