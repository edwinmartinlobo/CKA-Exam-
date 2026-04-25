# Lab L03: Sidecar Pattern: Multi-Container Pod with Shared Volume

**Difficulty:** 🟢 Foundational
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 01-pods
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
A logging sidecar tails a file written by the main app. Both containers must share a volume.

## Objectives
- Create pod `app-with-sidecar` in ns `default` with two containers:
-   - `app`: `busybox:1.36` running `sh -c 'while true; do date >> /var/log/app.log; sleep 2; done'`
-   - `logger`: `busybox:1.36` running `sh -c 'tail -f /var/log/app.log'`
- Both share an `emptyDir` volume mounted at `/var/log`

## Constraints
- Single pod, two containers, one shared `emptyDir`

## Success Criteria
- `kubectl logs app-with-sidecar -c logger` shows date timestamps
- `kubectl exec app-with-sidecar -c app -- cat /var/log/app.log` shows the same data

## Hints (use only if stuck >5 min)
1. Generate a single-container YAML with `$do`, then add the second container manually.
2. `spec.volumes` declares the volume; each container's `volumeMounts` references it by name.
3. Volume type: `emptyDir: {}` — no persistence needed.

## Stretch Goals
- Add a third init container that writes a header line into the shared file before main containers start
