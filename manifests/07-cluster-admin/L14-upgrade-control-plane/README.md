# Lab L14: Upgrade Control Plane (vN → vN+1) with kubeadm

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 20 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
Every CKA exam tests this. Drain, upgrade kubeadm, run `kubeadm upgrade`, upgrade kubelet+kubectl, uncordon.

## Objectives
- On `cp1`: drain itself with `--ignore-daemonsets`
- Bump `kubeadm` apt package to next minor; run `kubeadm upgrade plan` then `kubeadm upgrade apply`
- Bump `kubelet` and `kubectl`, restart kubelet
- Uncordon cp1

## Constraints
- Workers must remain on old version through this lab

## Success Criteria
- `kubectl get nodes` shows cp1 on the new version, w1/w2 still on old
- Cluster is fully functional: deploy a test pod and verify scheduling

## Hints (use only if stuck >5 min)
1. `apt-mark unhold kubeadm && apt install kubeadm=<ver> && apt-mark hold kubeadm`.
2. `kubeadm upgrade plan` reads what's installed and tells you target versions.
3. Skew policy: kubelet may be one minor older than apiserver. Keep that invariant.

## Stretch Goals
- Read `/etc/kubernetes/manifests/kube-apiserver.yaml` before/after to see what changed
