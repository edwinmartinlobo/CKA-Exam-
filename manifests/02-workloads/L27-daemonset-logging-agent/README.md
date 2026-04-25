# Lab L27: DaemonSet: Logging Agent on Every Node

**Difficulty:** 🟡 Intermediate
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
Standard pattern: one logging/monitoring pod per node. DaemonSet is the only K8s resource type with this guarantee.

## Objectives
- Create DaemonSet `node-logger` in ns `logging` running `busybox:1.36` with command `sh -c 'while true; do echo $(hostname); sleep 30; done'`
- Verify exactly one pod per node, including control-plane (you'll need a toleration)

## Constraints
- Must include toleration for `node-role.kubernetes.io/control-plane:NoSchedule` so it lands on the cp

## Success Criteria
- `kubectl get pods -n logging -l app=node-logger -o wide` shows one pod per node, distinct NODE column
- Pod count == node count from `kubectl get nodes`

## Hints (use only if stuck >5 min)
1. There's no imperative `kubectl create ds` — start from a deployment YAML and change `kind: DaemonSet`, remove `replicas` and `strategy`.
2. Tolerate the control-plane taint with `key=node-role.kubernetes.io/control-plane, operator=Exists, effect=NoSchedule`.
3. DaemonSets use `updateStrategy: RollingUpdate` by default.

## Stretch Goals
- Add a `nodeSelector` so it only runs on workers; observe DS scaling to 2 pods
