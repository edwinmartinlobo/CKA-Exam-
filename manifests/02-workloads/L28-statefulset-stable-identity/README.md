# Lab L28: StatefulSet with Stable Network Identity + PVCs

**Difficulty:** 🟡 Intermediate
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
StatefulSet is for stateful apps that need predictable pod names and per-pod storage. Different scaling and networking guarantees from Deployment.

## Objectives
- Create headless Service `db` (clusterIP: None, port 5432, selector app=db)
- Create StatefulSet `db` with 3 replicas of `nginx:1.25`, `serviceName: db`, with `volumeClaimTemplates` requesting 1Gi each
- Verify pods named `db-0`, `db-1`, `db-2` exist with stable DNS records

## Constraints
- Service must be headless (clusterIP: None) for per-pod DNS

## Success Criteria
- `kubectl exec -it db-0 -- nslookup db-1.db.default.svc.cluster.local` resolves
- `kubectl get pvc` shows three PVCs bound, one per pod
- Pod names are deterministic: db-0, db-1, db-2

## Hints (use only if stuck >5 min)
1. `spec.serviceName` must reference an existing headless Service before pods come up.
2. PVCs are auto-named `<volumeClaimTemplate-name>-<pod-name>`.
3. StatefulSet pods come up sequentially by ordinal.

## Stretch Goals
- Delete db-1 and watch it return with the same name and same PVC attached
