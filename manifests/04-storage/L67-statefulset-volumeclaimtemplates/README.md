# Lab L67: StatefulSet with volumeClaimTemplates

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 04-storage
**CKA Domain:** Storage (10%)

## Scenario
Each StatefulSet replica gets its own PVC, automatically created by the controller.

## Objectives
- Create StatefulSet `data-store` (3 replicas) with `volumeClaimTemplates` requesting 1Gi each
- Verify 3 PVCs are created, named `<template>-<pod>-0/1/2`
- Scale to 5 replicas — 5 PVCs total
- Scale back to 3 — observe that PVCs from replicas 3 and 4 stay (not auto-deleted)

## Constraints
- No standalone PVCs — only volumeClaimTemplates

## Success Criteria
- Each pod has its own PVC bound to a unique PV
- PVCs persist after scale-down

## Hints (use only if stuck >5 min)
1. `volumeClaimTemplates` is an array of PVC specs at the StatefulSet root.
2. PVC naming: `<template-name>-<statefulset-name>-<ordinal>`.
3. PVCs aren't garbage-collected on scale-down — manual cleanup required.

## Stretch Goals
- Use a `persistentVolumeClaimRetentionPolicy` (1.27+) to auto-delete PVCs on scale-down
