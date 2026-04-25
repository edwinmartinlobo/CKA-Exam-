# Lab L20: Backup → Delete Deployment → Restore → Verify (End-to-End)

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
The most realistic etcd drill: take a snapshot, then 'oops' delete a critical deployment, then prove restore brings it back.

## Objectives
- Create deployment `important` with 3 replicas of nginx
- Take an etcd snapshot
- Delete the deployment
- Restore etcd from the snapshot
- Confirm `important` is back

## Constraints
- Do this on Multipass — kind's static-pod etcd makes restore fragile

## Success Criteria
- Pre-snapshot: `kubectl get deploy important` exists
- After delete: gone
- After restore: back, with same UID and replica count

## Hints (use only if stuck >5 min)
1. Capture the deployment UID before snapshot — it should match after restore (proves identity, not just name).
2. Order matters: snapshot → mutate → restore.
3. Restore wipes everything created after the snapshot, including pods you've launched manually.

## Stretch Goals
- Add a ConfigMap between snapshot and delete; verify it disappears after restore
