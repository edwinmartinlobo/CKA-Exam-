# Lab L19: Restore etcd from Snapshot — Full DR Drill

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
The cluster's etcd data is corrupted. Restore from the L17 snapshot. This is the headline CKA disaster drill.

## Objectives
- Stop the etcd static pod (move its manifest out of `/etc/kubernetes/manifests/`)
- Move existing `/var/lib/etcd/` aside (don't delete in case restore fails)
- Restore the snapshot to a new data dir with `etcdutl snapshot restore --data-dir=/var/lib/etcd`
- Move the manifest back; verify etcd starts and the apiserver returns to healthy

## Constraints
- kind makes this awkward — `kindest/node` runs etcd as a static pod inside the control-plane container. Multipass is the realistic environment.
- On Multipass: this is a clean drill; on kind: be aware paths/permissions differ.

## Success Criteria
- `kubectl get nodes` returns successfully after restore
- Cluster state matches snapshot point-in-time (objects added after snapshot are gone)

## Hints (use only if stuck >5 min)
1. etcd 3.6 moved restore to `etcdutl`. Older clusters use `etcdctl snapshot restore`.
2. After restore, the data-dir's owner/perms must be readable by etcd.
3. Update the static pod manifest if `--data-dir` differs from the original.

## Stretch Goals
- Time the entire drill — target <10 min start to healthy
