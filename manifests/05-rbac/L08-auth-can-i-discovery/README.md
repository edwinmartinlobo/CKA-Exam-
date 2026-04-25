# Lab L08: Permission Discovery with `kubectl auth can-i`

**Difficulty:** 🟡 Intermediate
**Time Target:** 5 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 05-rbac
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

## Scenario
You inherit a cluster and need to know exactly what a user/SA is allowed to do.

## Objectives
- List ALL permissions for `system:serviceaccount:default:default`
- Check whether the current user can create deployments in `kube-system`
- Check whether SA `prod:viewer` (from L06) can delete pods in `prod`

## Constraints
- No editing of resources — read-only inquiry

## Success Criteria
- Output of `kubectl auth can-i --list --as=...` shows verbs/resources table
- Each individual `can-i` returns yes/no clearly

## Hints (use only if stuck >5 min)
1. `kubectl auth can-i --list` dumps the matrix.
2. `-n <ns>` scopes the question to a namespace.
3. Combine with `--as` and `--as-group` to test specific identities.

## Stretch Goals
- Use `kubectl auth whoami` (1.28+) to inspect your current identity
