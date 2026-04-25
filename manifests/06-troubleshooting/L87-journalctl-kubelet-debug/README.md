# Lab L87: Read kubelet Logs via journalctl

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

> **Environment note:** This lab needs Multipass VMs — kind abstracts away kubeadm, /etc/kubernetes/manifests, kubelet, and the etcd static pod in ways that make this drill unrealistic. Spin up the Multipass cluster from L11–L13 first.

## Scenario
When kubectl can't help (apiserver down, node NotReady), kubelet's journald logs are the truth.

## Objectives
- On a worker (Multipass: ssh; kind: `docker exec`): `journalctl -u kubelet -n 100 --no-pager`
- Filter by time: `journalctl -u kubelet --since '5 minutes ago'`
- Follow live: `journalctl -u kubelet -f`
- Find error lines: `journalctl -u kubelet -p err`

## Constraints
- No kubectl in this lab — pure node-level debug

## Success Criteria
- You can extract recent kubelet errors from the journal
- You can correlate timestamps between events on a Pending pod and kubelet log lines

## Hints (use only if stuck >5 min)
1. `-u <unit>` filters by service.
2. `-p <priority>` filters by syslog level (err, warning, info).
3. `--since` / `--until` accept human-readable times.

## Stretch Goals
- Combine with `crictl ps -a` and `crictl logs <id>` for container-level debug from the node
