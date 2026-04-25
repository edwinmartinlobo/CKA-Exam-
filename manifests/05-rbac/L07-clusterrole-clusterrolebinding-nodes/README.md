# Lab L07: ClusterRole + ClusterRoleBinding for Cluster-Wide Node Read

**Difficulty:** 🟡 Intermediate
**Time Target:** 6 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 05-rbac
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

## Scenario
A monitoring user must read `nodes` across the entire cluster — no namespace scope.

## Objectives
- Create SA `monitor` in ns `monitoring` (create the ns)
- Create ClusterRole `node-reader` with verbs `get,list,watch` on `nodes`
- Bind via ClusterRoleBinding `node-reader-binding`

## Constraints
- Must be cluster-scoped — not a Role/RoleBinding

## Success Criteria
- `kubectl auth can-i list nodes --as=system:serviceaccount:monitoring:monitor` → yes
- `kubectl auth can-i list pods --as=system:serviceaccount:monitoring:monitor` → no

## Hints (use only if stuck >5 min)
1. Why ClusterRole instead of Role? Because `nodes` is a cluster-scoped resource.
2. `kubectl create clusterrole`, `kubectl create clusterrolebinding`.
3. Subject form is the same as RoleBinding: `--serviceaccount=monitoring:monitor`.

## Stretch Goals
- Add `nodes/metrics` to the ClusterRole and verify access
