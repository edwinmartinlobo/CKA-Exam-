# Lab L62: Static PV + PVC + Pod

**Difficulty:** 🟡 Intermediate
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 04-storage
**CKA Domain:** Storage (10%)

## Scenario
Manually pre-provision storage. Old-school but still on the exam.

## Objectives
- Create PV `pv-static` (1Gi, ReadWriteOnce, hostPath at /tmp/pv-static, StorageClass=manual)
- Create PVC `pvc-static` (1Gi, RWO, StorageClass=manual)
- Create pod that mounts the PVC at `/data`, write a file
- Delete the pod, recreate it, verify the file persists

## Constraints
- StorageClass must match between PV and PVC, both 'manual'

## Success Criteria
- `kubectl get pv pv-static` shows STATUS=Bound, CLAIM=default/pvc-static
- File written before delete is still present after recreate

## Hints (use only if stuck >5 min)
1. Both PV and PVC need matching `accessModes` and `storageClassName`.
2. PV bound to a PVC stays bound across pod restarts.
3. On kind, hostPath PVs survive within the node's container filesystem (until the kind container is destroyed).

## Stretch Goals
- Try creating a second PVC for the same PV — observe binding behavior
