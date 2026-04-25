# Lab L09: Debug a Pod Failing Due to Insufficient SA Permissions

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 05-rbac
**CKA Domain:** Troubleshooting (30%)

## Scenario
A pod that uses the K8s API to list services is crashing with 403s. The SA is missing a binding.

## Objectives
- Create ns `app`, SA `lister`, and a pod `api-client` (image `bitnami/kubectl:1.35`) running `sh -c 'kubectl get svc -A; sleep 3600'` with `serviceAccountName: lister`
- Observe the pod's logs show 403 forbidden
- Identify the missing permission and create a ClusterRoleBinding to grant `view` ClusterRole to `lister`
- Restart the pod and confirm it succeeds

## Constraints
- You must read logs to find the error before fixing

## Success Criteria
- `kubectl logs -n app api-client` initially shows `Forbidden`
- After fix, logs show a list of services from all namespaces

## Hints (use only if stuck >5 min)
1. The default SA in a fresh ns has no API permissions.
2. Built-in ClusterRole `view` is read-only across most resources.
3. After binding, you may need to delete+recreate the pod so it picks up the new permission (token is fine, but easier to restart).

## Stretch Goals
- Use a Role+RoleBinding scoped to ns `app` instead of cluster-wide
