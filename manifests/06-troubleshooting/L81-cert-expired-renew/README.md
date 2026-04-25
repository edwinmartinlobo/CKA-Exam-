# Lab L81: Certificate Expired — Renew with kubeadm

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
Cluster certificates expire annually. CKA tests `kubeadm certs renew`.

## Objectives
- Check current cert expiration: `kubeadm certs check-expiration`
- Renew all: `kubeadm certs renew all`
- Restart static pods (move manifest out, then back, OR: `kubectl delete pod -n kube-system <static-pod-name>`)
- Verify new expiration date

## Constraints
- No re-provisioning — renew in place

## Success Criteria
- `kubeadm certs check-expiration` shows new dates ~1 year out
- Cluster remains functional

## Hints (use only if stuck >5 min)
1. `kubeadm certs renew` rewrites cert files but doesn't restart processes.
2. Static pods only re-read certs after their pod is recreated — touch their manifest file.
3. `/etc/kubernetes/admin.conf` may also need rewriting if the apiserver cert changes.

## Stretch Goals
- Configure auto-renewal via a kubelet client cert with `--rotate-certificates`
