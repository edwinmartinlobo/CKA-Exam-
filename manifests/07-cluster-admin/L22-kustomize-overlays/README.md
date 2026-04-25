# Lab L22: Kustomize: Base + Dev/Prod Overlays

**Difficulty:** 🟡 Intermediate
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

## Scenario
Kustomize bakes overlays into kubectl directly. Make one base manifest serve dev and prod with different replica counts and image tags.

## Objectives
- Create `base/` with deployment.yaml + service.yaml + kustomization.yaml
- Create `overlays/dev/` and `overlays/prod/`, each with their own kustomization.yaml that patches replicas and image tag
- Verify with `kubectl kustomize overlays/dev` vs `overlays/prod`

## Constraints
- No Helm, no templating — pure Kustomize

## Success Criteria
- `kubectl kustomize overlays/dev` shows replicas=1, image=nginx:1.25
- `kubectl kustomize overlays/prod` shows replicas=5, image=nginx:1.27
- `kubectl apply -k overlays/dev` applies cleanly

## Hints (use only if stuck >5 min)
1. Use `patchesStrategicMerge` or `patches` (newer) in the overlay's kustomization.yaml.
2. Image tag overrides have a dedicated `images:` field — cleaner than a patch.
3. `kustomize build` standalone vs `kubectl kustomize` produce identical output.

## Stretch Goals
- Use `configMapGenerator` to inject env-specific values
