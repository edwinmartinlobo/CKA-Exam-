# Lab L82: Deployment Scaled But No Pods — ReplicaSet/Quota Issues

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
A deployment is set to 5 replicas but only 2 pods exist. The ReplicaSet is failing to create more.

## Objectives
- Set up: ResourceQuota in ns capping pods to 2; deployment with 5 replicas
- Verify deployment shows desired=5, ready=2
- Diagnose by reading the ReplicaSet's events
- Fix by either raising the quota or scaling down the deployment

## Constraints
- Identify the cause from `kubectl describe rs`, not the quota object directly

## Success Criteria
- `kubectl describe rs <name>` Events shows `forbidden: exceeded quota`
- After fix: 5 pods Running

## Hints (use only if stuck >5 min)
1. Deployment failures are reported on the ReplicaSet, not the Deployment object directly.
2. `kubectl describe deploy <name>` is summary; `kubectl describe rs <name>` is the truth.
3. Quota enforcement is at admission time — pods that fail quota never get created.

## Stretch Goals
- Inspect with `kubectl get events --field-selector involvedObject.kind=ReplicaSet`
