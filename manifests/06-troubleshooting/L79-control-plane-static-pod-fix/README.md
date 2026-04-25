# Lab L79: Control Plane Component Down — Fix via Static Pod Manifest

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
kube-apiserver pod isn't running. Diagnose and fix by editing its static pod manifest.

## Objectives
- Break: corrupt `/etc/kubernetes/manifests/kube-apiserver.yaml` (e.g., bad image tag, missing flag)
- Observe: kubectl commands fail with connection refused
- Diagnose by reading kubelet logs (only signal source — apiserver is down)
- Fix the manifest; kubelet auto-recreates the pod within 20s

## Constraints
- Don't have a working kubectl — you're operating on the node directly

## Success Criteria
- kubectl from your laptop fails initially
- After fix: connection works again
- `crictl ps` (on the node) shows the new apiserver container

## Hints (use only if stuck >5 min)
1. Static pods are watched by kubelet — `journalctl -u kubelet` is your only log source.
2. Backup the manifest before editing. Always.
3. If the apiserver image tag is wrong, kubelet will report ImagePullBackOff in `crictl ps -a`.

## Stretch Goals
- Repeat for kube-controller-manager and kube-scheduler
