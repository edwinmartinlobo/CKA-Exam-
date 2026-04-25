# Lab L12: `kubeadm init` + Calico CNI + Worker Joins

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 25 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
Bring the kubeadm control plane up, install a CNI, join the workers.

## Objectives
- On `cp1`: `kubeadm init --pod-network-cidr=192.168.0.0/16 --apiserver-advertise-address=<cp1-ip>`
- Copy admin.conf to `~/.kube/config` on `cp1`
- Install Calico via the operator manifest matching K8s 1.35
- Run `kubeadm join` on `w1` and `w2` using the printed token

## Constraints
- No `kubectl taint` to schedule on control plane — keep it pristine

## Success Criteria
- `kubectl get nodes` on cp1 shows all 3 Ready
- `kubectl get pods -n calico-system` all Running
- `kubectl get pods -n kube-system` shows coredns Ready (proves CNI works)

## Hints (use only if stuck >5 min)
1. If you lose the join token: `kubeadm token create --print-join-command` on cp1.
2. Calico installation: `kubectl create -f tigera-operator.yaml` then `kubectl apply -f custom-resources.yaml`.
3. Watch `kubectl get pods -n kube-system -w` while CNI initializes.

## Stretch Goals
- Replace Calico with Flannel; observe what changes
