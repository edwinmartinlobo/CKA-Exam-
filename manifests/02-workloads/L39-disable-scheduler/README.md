# Lab L39: Disable Scheduler, Observe Pod Pending

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
Understand the role of kube-scheduler by killing it and watching what happens.

## Objectives
- On the control plane: move `/etc/kubernetes/manifests/kube-scheduler.yaml` aside
- Create a new pod (any image) — observe it sticks in Pending
- Restore the manifest; pod schedules within seconds

## Constraints
- kind makes this tricky — the cp is a container; use `docker exec cka-control-plane mv ...`. Multipass is cleaner.

## Success Criteria
- While scheduler down: `kubectl get pods` shows new pod Pending with no Scheduled event
- After restore: pod transitions to Running

## Hints (use only if stuck >5 min)
1. Static pods are managed by kubelet from `/etc/kubernetes/manifests/`. Removing the file kills the pod.
2. `kubectl get pods -n kube-system` shows the kube-scheduler pod disappear when manifest is moved.
3. Use nodeName trick (L38) to schedule pods even with scheduler down.

## Stretch Goals
- Try the same with kube-controller-manager and observe what fails
