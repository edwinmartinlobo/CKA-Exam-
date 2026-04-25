# Lab L78: Node NotReady — Walk the Diagnosis Tree

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
A worker node goes NotReady. Common causes: kubelet crashed, container runtime down, network plugin failed, disk pressure.

## Objectives
- Pick a worker (Multipass: ssh in; kind: `docker exec`)
- Stop kubelet (`systemctl stop kubelet`) — observe NotReady within 40s (heartbeat timeout)
- Diagnose: `kubectl describe node <name>` shows conditions; `journalctl -u kubelet -n 50`
- Restart kubelet, verify Ready

## Constraints
- Don't reboot the node — fix at the service level

## Success Criteria
- Node transitions Ready → NotReady → Ready
- You can correlate the cause from journalctl logs

## Hints (use only if stuck >5 min)
1. Node Ready condition is set by kubelet's heartbeat; gone after `node-monitor-grace-period` (40s).
2. Other causes: containerd down, CNI not initialized (check `/etc/cni/net.d`).
3. Disk pressure / memory pressure are also Conditions on Node.

## Stretch Goals
- Stop containerd instead and observe a different failure mode
