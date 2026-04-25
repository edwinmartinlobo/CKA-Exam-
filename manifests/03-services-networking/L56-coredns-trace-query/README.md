# Lab L56: Inspect CoreDNS, Trace a Pod's DNS Query

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Understand what happens when a pod resolves a service name.

## Objectives
- Read the CoreDNS configmap (`kubectl -n kube-system get cm coredns -o yaml`) and identify the `kubernetes` plugin block
- From a debug pod, run `nslookup -debug kubernetes.default.svc.cluster.local` and observe response details
- Inspect `/etc/resolv.conf` inside a pod and explain `search` and `ndots`

## Constraints
- No CoreDNS edits in this lab — read-only

## Success Criteria
- You can identify the cluster.local zone in the Corefile
- You can explain why `kubernetes` resolves to a ClusterIP from inside a pod

## Hints (use only if stuck >5 min)
1. `/etc/resolv.conf` `ndots:5` means short names like `kubernetes` are tried with all `search` suffixes before being treated as FQDN.
2. CoreDNS forwards external queries via the `forward` plugin (typically to upstream resolvers).
3. `kubectl logs -n kube-system -l k8s-app=kube-dns` shows recent queries (after enabling the log plugin).

## Stretch Goals
- Enable the `log` plugin in the Corefile and observe queries in real time
