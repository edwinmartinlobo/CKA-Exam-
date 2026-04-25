# Lab L71: ImagePullBackOff: Wrong Image / Auth

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
Two flavors of pull failure: typo in image name vs. private registry without auth.

## Objectives
- Pod 1: `image: nginx:1.99-doesnt-exist` — observe ImagePullBackOff with manifest-unknown
- Pod 2: `image: ghcr.io/some-private/repo:latest` — observe ImagePullBackOff with auth-required (or fix with imagePullSecret)
- For Pod 2: create a docker-registry secret and reference it via `imagePullSecrets`

## Constraints
- Don't change the image to a public one — fix via auth

## Success Criteria
- Pod 1 events show 'manifest unknown' or similar — fix by using a real tag
- Pod 2 with imagePullSecret pulls successfully (or gracefully fails with clear auth error)

## Hints (use only if stuck >5 min)
1. `kubectl create secret docker-registry <name> --docker-server=... --docker-username=... --docker-password=...`.
2. imagePullSecrets is a pod-spec field (a list of secret name refs).
3. Per-SA `imagePullSecrets` apply to all pods using that SA — convenient.

## Stretch Goals
- Configure a private registry mirror via containerd config and avoid imagePullSecrets entirely
