# Lab L04: Init Container Waits for a Service

**Difficulty:** 🟢 Foundational
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 01-pods
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
A web app fails if its database isn't ready yet. Use an init container to gate startup until the DB Service has endpoints.

## Objectives
- Create Service `db` (ClusterIP, port 5432, selector `app=db`) — no backing pods yet
- Create pod `web` (image `nginx:1.25`) with an init container `wait-for-db` (`busybox:1.36`) that loops `nslookup db.default.svc.cluster.local` until it resolves to an IP, then exits 0
- Verify `web` stays in `Init:0/1` until you create a backing deployment for `db`

## Constraints
- Don't create the db deployment until you've observed `web` blocked on init
- Init container must exit 0 cleanly once DNS resolves

## Success Criteria
- `kubectl get pod web` shows `Init:0/1` initially, then `Running` after backing pods exist
- `kubectl logs web -c wait-for-db` shows the resolution attempts

## Hints (use only if stuck >5 min)
1. Init containers run sequentially before main containers and must each succeed.
2. Use `until nslookup db; do sleep 2; done` in the init container's command.
3. Backing deploy: `kubectl create deploy db --image=postgres:16 && kubectl label pod -l app=db app=db` — or set selectors via labels at creation.

## Stretch Goals
- Use `kubectl wait --for=condition=Ready pod/web --timeout=60s` and observe it block then unblock
