# Lab L23: Imperative Deployment, Scale, Inspect ReplicaSet

**Difficulty:** 🟢 Foundational
**Time Target:** 5 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Build muscle memory for the most common exam command.

## Objectives
- Create deployment `web` with 3 replicas of `nginx:1.25` in ns `default` (imperative)
- Scale to 5 replicas (imperative)
- List the underlying ReplicaSet and explain its name structure

## Constraints
- No YAML files written — imperative only

## Success Criteria
- `kubectl get deploy web` shows READY 5/5
- `kubectl get rs -l app=web` shows one RS with 5 replicas

## Hints (use only if stuck >5 min)
1. `kubectl create deploy <name> --image=<img> --replicas=N`.
2. `kubectl scale deploy/web --replicas=5`.
3. RS name = `<deploy>-<podtemplate-hash>` — same hash across all RSs of one deploy means same template.

## Stretch Goals
- Capture YAML with `$do` and apply, then scale via `kubectl edit`
