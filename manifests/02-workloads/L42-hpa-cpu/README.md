# Lab L42: Horizontal Pod Autoscaler on CPU

**Difficulty:** 🟡 Intermediate
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
HPA scales replicas based on observed metrics. Requires metrics-server installed in the cluster.

## Objectives
- Install `metrics-server` (use the kind-friendly variant with `--kubelet-insecure-tls`)
- Verify `kubectl top nodes` works
- Create deployment `php-apache` (image `registry.k8s.io/hpa-example`) with CPU request=200m, expose as Service
- Create HPA targeting 50% CPU, min=1, max=5
- Generate load; observe HPA scale up; stop load; observe scale-down (cooldown ~5min)

## Constraints
- Don't fake load with random replicas — use a real load generator pod (`busybox` wget loop)

## Success Criteria
- `kubectl get hpa` shows TARGETS approaching 50%, REPLICAS scaling up
- After load stops, replicas decrease back to 1 (post-cooldown)

## Hints (use only if stuck >5 min)
1. metrics-server needs `--kubelet-insecure-tls` on kind because of self-signed kubelet certs.
2. `kubectl autoscale deploy php-apache --cpu-percent=50 --min=1 --max=5`.
3. Load generator: `kubectl run -i --tty load-gen --image=busybox -- /bin/sh -c 'while true; do wget -q -O- http://php-apache; done'`.

## Stretch Goals
- Switch to a memory-based HPA via `autoscaling/v2` + custom metric definition
