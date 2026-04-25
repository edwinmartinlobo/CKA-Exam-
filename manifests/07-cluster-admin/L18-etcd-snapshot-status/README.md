# Lab L18: Verify Snapshot Integrity

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 3 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

## Scenario
After taking a snapshot, prove it's valid before you trust it for restore.

## Objectives
- Run `snapshot status` on the snapshot from L17
- Read off: hash, revision, total keys, total size

## Constraints
- Use `--write-out=table` for human-readable output

## Success Criteria
- Output shows a non-zero hash and a key count > 100 (kind cluster has built-ins)

## Hints (use only if stuck >5 min)
1. etcd 3.6: `etcdutl snapshot status <file>`. etcd 3.5 and earlier: `etcdctl snapshot status <file>`.
2. No need for endpoints/certs — snapshot status reads the local file only.
3. `--write-out=json` for scriptable parsing.

## Stretch Goals
- Corrupt the snapshot (truncate it) and observe `status` error
