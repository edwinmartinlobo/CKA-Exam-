# Lab L17: etcd Snapshot Save — Take a Backup

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

## Scenario
The exam will ask you to back up etcd to a specific path. You must produce the right `etcdctl snapshot save` command from memory.

## Objectives
- Take a snapshot of the kind etcd to `/var/lib/etcd/lab17-snap.db` (inside the etcd pod)
- Use the correct endpoints + cacert/cert/key paths from `/etc/kubernetes/pki/etcd/`
- Copy the snapshot off to `~/cka-lab/lab17-snap.db` on your laptop

## Constraints
- No shell wrapper inside the etcd pod — it's distroless. Use `kubectl exec --` directly.

## Success Criteria
- `ls -la ~/cka-lab/lab17-snap.db` shows a non-empty file
- `etcdctl snapshot status ~/cka-lab/lab17-snap.db --write-out=table` (or `etcdutl` on 3.6+) shows revision/keys

## Hints (use only if stuck >5 min)
1. Endpoints: `https://127.0.0.1:2379`. Certs at `/etc/kubernetes/pki/etcd/{ca.crt,server.crt,server.key}`.
2. Pull the file off with `docker cp cka-control-plane:/var/lib/etcd/lab17-snap.db ~/cka-lab/`.
3. If status fails: in etcd 3.6 it moved to `etcdutl`. The exam may still be on 3.5.

## Stretch Goals
- Schedule a snapshot every 5 minutes via a CronJob writing to a hostPath
