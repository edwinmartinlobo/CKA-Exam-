# Lab L33: ConfigMap Update: Who Sees It, Who Doesn't

**Difficulty:** 🟢 Foundational
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
A subtle gotcha: env-var-mounted ConfigMaps don't update on edit; file-mounted ones do (eventually).

## Objectives
- Create cm `cfg` with `--from-literal=mode=A`
- Pod 1: consumes `cfg` as env var
- Pod 2: consumes `cfg` as a mounted file
- Update cm to `mode=B`. Wait 60s. Compare what each pod sees.

## Constraints
- Don't restart either pod

## Success Criteria
- Pod 1 (env var) still shows `mode=A`
- Pod 2 (file mount) eventually shows `mode=B` (kubelet refreshes mounted files)

## Hints (use only if stuck >5 min)
1. Env vars are baked at pod start; the only way to refresh is restart.
2. Mounted ConfigMap files are kept in sync by kubelet (TTL ~1 min).
3. `kubectl exec` repeatedly to confirm.

## Stretch Goals
- Use a `configMap.optional: true` reference and delete the cm — observe pod behavior
