# Lab L06: ServiceAccount + Role + RoleBinding (Read-Only Pods)

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 05-rbac
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

## Scenario
An ops user needs to view pod state in the `prod` namespace but must not modify anything.

## Objectives
- Create ns `prod`
- Create ServiceAccount `viewer` in ns `prod`
- Create Role `pod-reader` (verbs: `get,list,watch` on `pods`) in ns `prod`
- Bind `pod-reader` to `viewer` via RoleBinding `pod-reader-binding`

## Constraints
- All resources scoped to ns `prod` only

## Success Criteria
- `kubectl auth can-i list pods --as=system:serviceaccount:prod:viewer -n prod` → yes
- `kubectl auth can-i delete pods --as=system:serviceaccount:prod:viewer -n prod` → no
- `kubectl auth can-i list pods --as=system:serviceaccount:prod:viewer -n default` → no

## Hints (use only if stuck >5 min)
1. `kubectl create sa`, `kubectl create role`, `kubectl create rolebinding` all support imperative form.
2. RoleBinding subject syntax: `--serviceaccount=<ns>:<name>`.
3. Test with `--as=system:serviceaccount:prod:viewer` to impersonate the SA.

## Stretch Goals
- Extend Role to include `services` read access; verify can-i for both
