# Lab L21: Install nginx-ingress via Helm with Custom Values

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 07-cluster-admin
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

## Scenario
Helm is the de facto K8s package manager. CKA touches it lightly — install, upgrade, list, uninstall.

## Objectives
- Add the `ingress-nginx` Helm repo and update
- Install release `ingress` in ns `ingress-nginx` with values: `controller.replicaCount=2`, `controller.service.type=ClusterIP`
- Verify both replicas Running, then `helm upgrade` to set `replicaCount=1`
- `helm uninstall` cleanly

## Constraints
- Use `--values` file or `--set` flags — no editing the chart

## Success Criteria
- `helm list -n ingress-nginx` shows the release in DEPLOYED state
- `kubectl get pods -n ingress-nginx` shows the configured replica count

## Hints (use only if stuck >5 min)
1. Repo: `helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx`.
2. `helm install <release> <chart> --namespace <ns> --create-namespace --set key=value`.
3. `helm get values <release>` shows what overrides are in effect.

## Stretch Goals
- Diff the rendered manifests between two value files using `helm template`
