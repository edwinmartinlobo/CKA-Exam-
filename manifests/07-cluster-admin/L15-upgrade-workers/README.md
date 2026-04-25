# Lab L15: Upgrade Worker Nodes One at a Time (Drain/Uncordon)

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
Workers are upgraded one at a time after the control plane. Workloads must stay available throughout.

## Objectives
- On `cp1`: `kubectl drain w1 --ignore-daemonsets --delete-emptydir-data`
- On `w1`: bump kubeadm, run `kubeadm upgrade node`, bump kubelet/kubectl, restart kubelet
- On `cp1`: `kubectl uncordon w1`
- Repeat for `w2`

## Constraints
- Don't drain both workers at once — that breaks availability

## Success Criteria
- All nodes on the new version after the lab
- A test deployment with 3 replicas stayed Available throughout (use `kubectl get deploy -w`)

## Hints (use only if stuck >5 min)
1. `kubeadm upgrade node` is what workers run, not `apply`.
2. Drain deletes pods; PDBs (PodDisruptionBudgets) can block drain — `--force` only as last resort.
3. Verify with `kubectl get nodes -o wide` between each worker.

## Stretch Goals
- Add a PDB to a 2-replica deployment and try draining — observe blocking
