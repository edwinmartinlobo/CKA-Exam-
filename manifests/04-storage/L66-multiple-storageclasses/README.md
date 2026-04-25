# Lab L66: Multiple StorageClasses with Different Defaults

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 04-storage
**CKA Domain:** Storage (10%)

## Scenario
Real clusters have multiple storage tiers. You must understand which becomes default and how PVCs select between them.

## Objectives
- Create a second SC `fast` (provisioner: rancher.io/local-path, parameters differ)
- Mark `fast` as the default (annotation), and remove the default annotation from `standard`
- Create a PVC with no `storageClassName` — verify it gets `fast`
- Create a PVC with `storageClassName: standard` — verify it uses `standard`

## Constraints
- Only one SC may be default at a time (cluster ignores multiple defaults)

## Success Criteria
- `kubectl get sc` shows exactly one with (default)
- Default-using PVC bound to a PV from `fast`
- Explicit-using PVC bound to a PV from `standard`

## Hints (use only if stuck >5 min)
1. Default annotation: `storageclass.kubernetes.io/is-default-class: "true"`.
2. Patch SCs imperatively: `kubectl patch sc <name> -p '{"metadata":{"annotations":{"storageclass.kubernetes.io/is-default-class":"false"}}}'`.
3. If multiple SCs are default, the API server picks alphabetically (don't rely on this).

## Stretch Goals
- Build a third SC and explicitly set `storageClassName: ""` on a PVC — what happens?
