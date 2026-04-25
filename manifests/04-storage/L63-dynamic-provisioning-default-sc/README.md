# Lab L63: Dynamic Provisioning with Default StorageClass

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 04-storage
**CKA Domain:** Storage (10%)

## Scenario
Modern way: PVC alone triggers PV creation via a provisioner.

## Objectives
- Verify kind's default StorageClass is `standard` (provisioner: rancher.io/local-path)
- Create PVC `dyn-pvc` (1Gi, RWO, no storageClassName field — uses default)
- Verify a PV is auto-created and bound
- Mount in a pod, write data, delete pod, recreate, verify persistence

## Constraints
- Don't pre-create a PV

## Success Criteria
- `kubectl get pv` shows a new PV named `pvc-<uid>` after creating the PVC
- PVC status: Bound

## Hints (use only if stuck >5 min)
1. `kubectl get sc` — the one with `(default)` annotation is what gets used.
2. If no default SC: PVCs without storageClassName stay Pending.
3. `local-path` provisioner is a single-node provisioner — works on kind.

## Stretch Goals
- Set a different StorageClass as default and observe which one new PVCs use
