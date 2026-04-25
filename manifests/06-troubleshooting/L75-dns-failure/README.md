# Lab L75: DNS Lookup Failing in a Pod

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
A pod can't resolve service names. Could be CoreDNS down, NetworkPolicy, or pod-level DNS config.

## Objectives
- From a debug pod: `nslookup kubernetes.default.svc.cluster.local` — fails
- Walk the diagnosis: CoreDNS pods Ready? `kube-dns` service has endpoints? NetworkPolicy blocking egress to kube-dns?
- Fix and confirm

## Constraints
- Identify which layer is broken before fixing

## Success Criteria
- You can name the broken component before fixing
- After fix: nslookup succeeds

## Hints (use only if stuck >5 min)
1. Check `kubectl get pods -n kube-system -l k8s-app=kube-dns` first.
2. Check `kubectl get svc -n kube-system kube-dns` and `kubectl get endpoints -n kube-system kube-dns`.
3. /etc/resolv.conf inside pod points at kube-dns service IP.

## Stretch Goals
- Use `dnsutils` pod and run `dig +trace` to see the full resolution path
