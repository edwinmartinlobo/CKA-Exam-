# Lab L45: LoadBalancer in kind (Cloud-Provider-Kind / MetalLB)

**Difficulty:** 🟢 Foundational
**Time Target:** 15 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
In real clusters, type LoadBalancer requests an external IP from the cloud. kind needs a stand-in.

## Objectives
- Install `cloud-provider-kind` (recommended) OR `MetalLB` to provision external IPs
- Create a LoadBalancer service for `web`
- Verify it gets an EXTERNAL-IP (not stuck in <pending>)
- Curl the EXTERNAL-IP from your laptop

## Constraints
- No port-forwarding hacks — must work via the assigned IP

## Success Criteria
- `kubectl get svc web` EXTERNAL-IP populated with an IP
- curl from laptop succeeds against that IP

## Hints (use only if stuck >5 min)
1. cloud-provider-kind runs locally on your laptop and watches for LoadBalancer services.
2. MetalLB requires a configmap defining an IP pool from your kind subnet (`docker network inspect kind | grep Subnet`).
3. If EXTERNAL-IP stays <pending>, the LB controller isn't running.

## Stretch Goals
- Compare cloud-provider-kind (zero-config) vs MetalLB (more realistic to production)
