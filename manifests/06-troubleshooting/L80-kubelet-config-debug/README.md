# Lab L80: kubelet Won't Start — Read journald Logs

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
kubelet exits on startup. The issue is in its config file. Find it via systemd logs.

## Objectives
- Corrupt `/var/lib/kubelet/config.yaml` (e.g., invalid YAML or wrong cgroupDriver)
- Restart kubelet, observe failure: `systemctl status kubelet` shows failed
- Read `journalctl -xeu kubelet` to find the error message
- Fix and restart — service comes back up

## Constraints
- No `kubectl describe` available — kubelet must come up before node is Ready

## Success Criteria
- You can identify the bad field from journalctl output
- After fix: `systemctl status kubelet` Active (running)

## Hints (use only if stuck >5 min)
1. `/var/lib/kubelet/config.yaml` is the runtime config; `/var/lib/kubelet/kubeadm-flags.env` is the CLI flag overrides.
2. `systemctl cat kubelet` shows the unit file with all flags.
3. cgroupDriver mismatch with containerd is the #1 real-world failure.

## Stretch Goals
- Change the kubelet's --cgroup-driver and observe the failure mode end-to-end
