# Lab L16: Upgrade kubelet + kubectl on All Nodes

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
The often-forgotten step: kubeadm upgrades the control plane components, but kubelet/kubectl on each node are separate apt packages.

## Objectives
- On every node: `apt-mark unhold kubelet kubectl && apt install kubelet=<ver> kubectl=<ver> && apt-mark hold ...`
- Restart kubelet via `systemctl daemon-reload && systemctl restart kubelet`
- Confirm version on each node with `kubectl get nodes -o wide`

## Constraints
- Drain before kubelet upgrade on workers; don't on cp (already drained in L14)

## Success Criteria
- `kubectl get nodes` VERSION column shows the new version uniformly

## Hints (use only if stuck >5 min)
1. kubelet version is reported in `kubectl get nodes` (KUBELET-VERSION column).
2. Don't forget `daemon-reload` if the systemd unit changed.
3. kubectl on the local host (your laptop) is independent — upgrade it separately if needed.

## Stretch Goals
- Verify kube-proxy was upgraded as part of `kubeadm upgrade apply` (it was — confirm with `kubectl -n kube-system get ds kube-proxy -o yaml | grep image`)
