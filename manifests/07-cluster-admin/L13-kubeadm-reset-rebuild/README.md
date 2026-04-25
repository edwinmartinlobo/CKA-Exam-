# Lab L13: `kubeadm reset` + Rebuild — the "I Broke It" Drill

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 20 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
Practice the muscle memory of nuking a node and re-joining it. In the exam this is the recovery move when something corrupts state.

## Objectives
- On `w2`: `kubeadm reset -f`, clean `/etc/cni/net.d`, flush iptables
- Re-join `w2` using a freshly generated token from `cp1`
- Confirm the node returns to Ready and pods schedule on it

## Constraints
- Only nuke `w2` — `cp1` and `w1` must stay healthy

## Success Criteria
- During the drill: `kubectl get nodes` shows `w2` NotReady → gone → back as Ready
- Pre-existing pods on `w1` and apps remain Running

## Hints (use only if stuck >5 min)
1. `kubeadm reset` cleans most kubelet state; CNI configs in `/etc/cni/net.d` linger.
2. Iptables flush: `iptables -F && iptables -t nat -F && iptables -t mangle -F && iptables -X`.
3. Token: `kubeadm token create --print-join-command` (1-line output you paste on the worker).

## Stretch Goals
- Reset and rebuild `cp1` — the scariest version of the drill
