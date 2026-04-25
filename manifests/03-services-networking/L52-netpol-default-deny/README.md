# Lab L52: NetworkPolicy: Default-Deny-All in a Namespace

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 5 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Lock down a namespace so only explicitly allowed traffic flows. Default-deny is the foundation.

## Objectives
- Create ns `secure`, deploy two pods (`a`, `b`)
- Apply NetworkPolicy `default-deny` selecting all pods, ingress=[] and egress=[]
- Verify `a` cannot reach `b` (and neither can reach DNS)

## Constraints
- Calico is required in kind (default kindnet doesn't enforce NetworkPolicies). May need to swap CNI.

## Success Criteria
- `kubectl exec a -n secure -- wget -qO- --timeout=3 b` times out
- Removing the policy restores connectivity

## Hints (use only if stuck >5 min)
1. `podSelector: {}` matches all pods; empty `ingress` and `egress` arrays mean deny all.
2. kindnet doesn't enforce NetworkPolicy — install Calico or use kindnet's NP support if available in your kind version.
3. DNS will also be blocked — pods can't even resolve hostnames.

## Stretch Goals
- Add an egress allow-rule for kube-dns and observe DNS works again
