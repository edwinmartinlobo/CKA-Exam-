# Lab L11: Multipass VMs + containerd + kubeadm Prereqs (3 nodes)

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 30 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
Build a real kubeadm cluster from scratch on Multipass VMs. This is the scenario CKA actually tests — kind hides too much.

## Objectives
- Provision 3 Ubuntu 22.04 Multipass VMs: `cp1` (2 CPU, 2 GB), `w1` (2 CPU, 2 GB), `w2` (2 CPU, 2 GB)
- On all 3: disable swap, load `br_netfilter` + `overlay` modules, set sysctls for forwarding/bridge
- On all 3: install containerd, configure `SystemdCgroup = true`, restart
- On all 3: install matching versions of `kubelet`, `kubeadm`, `kubectl` (pin to v1.35.x)

## Constraints
- No automation tooling beyond bash — type the commands

## Success Criteria
- `multipass list` shows all 3 VMs Running
- On each VM: `kubelet --version`, `kubeadm version`, `containerd --version` all match expectation
- On each VM: `swapon --show` is empty

## Hints (use only if stuck >5 min)
1. Multipass: `multipass launch 22.04 --name cp1 --cpus 2 --memory 2G --disk 10G`.
2. Apt packages live under `pkgs.k8s.io/core:/stable:/v1.35` repo; add the GPG key and apt source.
3. Hold packages: `apt-mark hold kubelet kubeadm kubectl`.

## Stretch Goals
- Script it as a single bash file you can re-run
