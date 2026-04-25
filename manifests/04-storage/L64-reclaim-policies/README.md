# Lab L64: Reclaim Policies: Retain vs Delete

**Difficulty:** 🟡 Intermediate
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 04-storage
**CKA Domain:** Storage (10%)

## Scenario
What happens to the PV when its PVC is deleted? Depends on the reclaim policy. Critical for data safety.

## Objectives
- Create three PVs with different policies: `pv-retain` (Retain), `pv-delete` (Delete)
- Bind each via a separate PVC, write data, then delete the PVC
- Observe: Retain → PV stays as Released; Delete → PV is removed entirely

## Constraints
- No dynamic provisioning here — static PVs only

## Success Criteria
- After PVC delete: `pv-retain` is in Released phase; `pv-delete` is gone
- Data on the underlying volume for Retain is still on disk

## Hints (use only if stuck >5 min)
1. `persistentVolumeReclaimPolicy` field on the PV spec.
2. Recycle is deprecated/removed; ignore it.
3. After Released, you must manually clean and re-bind a Retained PV.

## Stretch Goals
- Manually re-bind a Released PV by creating a new PVC and clearing `claimRef`
