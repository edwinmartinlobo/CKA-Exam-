# Lab L65: Online PVC Resize

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 04-storage
**CKA Domain:** Storage (10%)

## Scenario
Grow storage without downtime. Requires StorageClass with `allowVolumeExpansion: true`.

## Objectives
- Verify `standard` SC allows expansion (`kubectl get sc standard -o yaml | grep allowVolumeExpansion`)
- Create PVC at 1Gi, mount in a pod
- Edit PVC to request 2Gi
- Verify the PV resizes and the pod sees the new size

## Constraints
- No deletion+recreate — must be online resize

## Success Criteria
- `kubectl get pvc <name>` shows CAPACITY=2Gi after edit
- Pod can write up to the new limit

## Hints (use only if stuck >5 min)
1. If `allowVolumeExpansion: false`, the field is immutable on the SC — you'd need to recreate the SC.
2. Some volume drivers require a pod restart to see the new size.
3. On kind's local-path: expansion is essentially a no-op metadata update; real CSI drivers do filesystem resize.

## Stretch Goals
- Try shrinking instead — observe that K8s doesn't support volume shrinking
