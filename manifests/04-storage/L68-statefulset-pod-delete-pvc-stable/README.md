# Lab L68: Delete a StatefulSet Pod, PVC Stays

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 04-storage
**CKA Domain:** Storage (10%)

## Scenario
Prove the stability guarantee: pod death doesn't lose data, the new pod re-attaches the same PVC.

## Objectives
- Reuse `data-store` from L67
- Write a marker file to data-store-0's volume
- Delete pod data-store-0
- Wait for it to come back, verify the marker file is still there

## Constraints
- Don't recreate the StatefulSet — only delete the pod

## Success Criteria
- After pod deletion: same pod name (`data-store-0`) returns
- The marker file is preserved
- `kubectl get pvc` shows the PVC is unchanged (same UID)

## Hints (use only if stuck >5 min)
1. StatefulSet controller re-creates the pod with the same ordinal and re-binds the same PVC.
2. Check the pod's `volumes` field — the PVC reference matches before and after.
3. The PV underneath was never touched.

## Stretch Goals
- Delete the entire StatefulSet (with `--cascade=orphan`) — observe what happens to PVCs and pods
