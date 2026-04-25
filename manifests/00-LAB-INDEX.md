# CKA Lab Index — All 87 Labs

## Difficulty Legend
- 🟢 **Foundational** — core kubectl muscle memory; first 1–2 weeks
- 🟡 **Intermediate** — multi-resource scenarios; weeks 3–5
- 🔴 **Exam-realistic** — full disaster drills + uncommon edge cases; weeks 6+

## All Labs

| # | Title | Topic | Difficulty | Time | Path | Status |
|---|---|---|---|---|---|---|
| L01 | Create a Pod Imperatively, Regenerate as YAML | 01-pods | 🟢 Foundational | 3 min | `manifests/01-pods/L01-pod-imperative-yaml/` | ⬜ Not Started |
| L02 | Pod with Custom Command, Args, Env, and Labels (Imperative) | 01-pods | 🟢 Foundational | 5 min | `manifests/01-pods/L02-pod-command-args-env-labels/` | ⬜ Not Started |
| L03 | Sidecar Pattern: Multi-Container Pod with Shared Volume | 01-pods | 🟢 Foundational | 8 min | `manifests/01-pods/L03-multi-container-shared-volume/` | ⬜ Not Started |
| L04 | Init Container Waits for a Service | 01-pods | 🟢 Foundational | 10 min | `manifests/01-pods/L04-init-container-wait-for-service/` | ⬜ Not Started |
| L05 | Resource Requests/Limits and OOMKilled | 01-pods | 🟢 Foundational | 8 min | `manifests/01-pods/L05-resources-requests-limits/` | ⬜ Not Started |
| L06 | ServiceAccount + Role + RoleBinding (Read-Only Pods) | 05-rbac | 🟡 Intermediate | 8 min | `manifests/05-rbac/L06-sa-role-rolebinding-pod-read/` | ⬜ Not Started |
| L07 | ClusterRole + ClusterRoleBinding for Cluster-Wide Node Read | 05-rbac | 🟡 Intermediate | 6 min | `manifests/05-rbac/L07-clusterrole-clusterrolebinding-nodes/` | ⬜ Not Started |
| L08 | Permission Discovery with `kubectl auth can-i` | 05-rbac | 🟡 Intermediate | 5 min | `manifests/05-rbac/L08-auth-can-i-discovery/` | ⬜ Not Started |
| L09 | Debug a Pod Failing Due to Insufficient SA Permissions | 05-rbac | 🟡 Intermediate | 10 min | `manifests/05-rbac/L09-debug-failing-sa-permissions/` | ⬜ Not Started |
| L10 | Create a Kubeconfig for a New User and Switch Contexts | 05-rbac | 🟡 Intermediate | 12 min | `manifests/05-rbac/L10-kubeconfig-new-user/` | ⬜ Not Started |
| L11 | Multipass VMs + containerd + kubeadm Prereqs (3 nodes) | 07-cluster-admin | 🔴 Exam-realistic | 30 min | `manifests/07-cluster-admin/L11-multipass-kubeadm-prereqs/` | ⬜ Not Started |
| L12 | `kubeadm init` + Calico CNI + Worker Joins | 07-cluster-admin | 🔴 Exam-realistic | 25 min | `manifests/07-cluster-admin/L12-kubeadm-init-calico-join/` | ⬜ Not Started |
| L13 | `kubeadm reset` + Rebuild — the "I Broke It" Drill | 07-cluster-admin | 🔴 Exam-realistic | 20 min | `manifests/07-cluster-admin/L13-kubeadm-reset-rebuild/` | ⬜ Not Started |
| L14 | Upgrade Control Plane (vN → vN+1) with kubeadm | 07-cluster-admin | 🔴 Exam-realistic | 20 min | `manifests/07-cluster-admin/L14-upgrade-control-plane/` | ⬜ Not Started |
| L15 | Upgrade Worker Nodes One at a Time (Drain/Uncordon) | 07-cluster-admin | 🔴 Exam-realistic | 15 min | `manifests/07-cluster-admin/L15-upgrade-workers/` | ⬜ Not Started |
| L16 | Upgrade kubelet + kubectl on All Nodes | 07-cluster-admin | 🔴 Exam-realistic | 10 min | `manifests/07-cluster-admin/L16-upgrade-kubelet-kubectl/` | ⬜ Not Started |
| L17 | etcd Snapshot Save — Take a Backup | 07-cluster-admin | 🔴 Exam-realistic | 8 min | `manifests/07-cluster-admin/L17-etcd-snapshot-save/` | ⬜ Not Started |
| L18 | Verify Snapshot Integrity | 07-cluster-admin | 🔴 Exam-realistic | 3 min | `manifests/07-cluster-admin/L18-etcd-snapshot-status/` | ⬜ Not Started |
| L19 | Restore etcd from Snapshot — Full DR Drill | 07-cluster-admin | 🔴 Exam-realistic | 15 min | `manifests/07-cluster-admin/L19-etcd-restore-disaster-recovery/` | ⬜ Not Started |
| L20 | Backup → Delete Deployment → Restore → Verify (End-to-End) | 07-cluster-admin | 🔴 Exam-realistic | 12 min | `manifests/07-cluster-admin/L20-etcd-backup-delete-restore-verify/` | ⬜ Not Started |
| L21 | Install nginx-ingress via Helm with Custom Values | 07-cluster-admin | 🟡 Intermediate | 8 min | `manifests/07-cluster-admin/L21-helm-install-ingress-customize/` | ⬜ Not Started |
| L22 | Kustomize: Base + Dev/Prod Overlays | 07-cluster-admin | 🟡 Intermediate | 12 min | `manifests/07-cluster-admin/L22-kustomize-overlays/` | ⬜ Not Started |
| L23 | Imperative Deployment, Scale, Inspect ReplicaSet | 02-workloads | 🟢 Foundational | 5 min | `manifests/02-workloads/L23-deploy-imperative-scale-rs/` | ⬜ Not Started |
| L24 | Rolling Update + Rollback | 02-workloads | 🟢 Foundational | 8 min | `manifests/02-workloads/L24-rolling-update-rollback/` | ⬜ Not Started |
| L25 | Custom Rolling Update Strategy (maxSurge/maxUnavailable) | 02-workloads | 🟢 Foundational | 10 min | `manifests/02-workloads/L25-rolling-update-strategy/` | ⬜ Not Started |
| L26 | Pause Mid-Rollout, Change Strategy, Resume | 02-workloads | 🟢 Foundational | 8 min | `manifests/02-workloads/L26-pause-resume-rollout/` | ⬜ Not Started |
| L27 | DaemonSet: Logging Agent on Every Node | 02-workloads | 🟡 Intermediate | 8 min | `manifests/02-workloads/L27-daemonset-logging-agent/` | ⬜ Not Started |
| L28 | StatefulSet with Stable Network Identity + PVCs | 02-workloads | 🟡 Intermediate | 15 min | `manifests/02-workloads/L28-statefulset-stable-identity/` | ⬜ Not Started |
| L29 | Job: Run-to-Completion with Retries | 02-workloads | 🟡 Intermediate | 8 min | `manifests/02-workloads/L29-job-completion-retries/` | ⬜ Not Started |
| L30 | CronJob: Schedule + History Caps | 02-workloads | 🟡 Intermediate | 6 min | `manifests/02-workloads/L30-cronjob-history-limits/` | ⬜ Not Started |
| L31 | ConfigMap from Literal/File/EnvFile, Three Mount Styles | 02-workloads | 🟢 Foundational | 10 min | `manifests/02-workloads/L31-configmap-three-mounts/` | ⬜ Not Started |
| L32 | Secret: Env Var + File Mount | 02-workloads | 🟢 Foundational | 8 min | `manifests/02-workloads/L32-secret-env-and-file/` | ⬜ Not Started |
| L33 | ConfigMap Update: Who Sees It, Who Doesn't | 02-workloads | 🟢 Foundational | 10 min | `manifests/02-workloads/L33-configmap-update-propagation/` | ⬜ Not Started |
| L34 | Taint a Node + Pod Toleration | 02-workloads | 🔴 Exam-realistic | 8 min | `manifests/02-workloads/L34-taint-toleration/` | ⬜ Not Started |
| L35 | nodeSelector: Pin Pod to a Specific Node | 02-workloads | 🔴 Exam-realistic | 5 min | `manifests/02-workloads/L35-nodeselector-pin/` | ⬜ Not Started |
| L36 | nodeAffinity: Required vs Preferred | 02-workloads | 🔴 Exam-realistic | 10 min | `manifests/02-workloads/L36-nodeaffinity-required-preferred/` | ⬜ Not Started |
| L37 | podAntiAffinity: Spread Replicas Across Nodes | 02-workloads | 🔴 Exam-realistic | 10 min | `manifests/02-workloads/L37-podantiaffinity-spread/` | ⬜ Not Started |
| L38 | Manual Scheduling with `nodeName` | 02-workloads | 🔴 Exam-realistic | 5 min | `manifests/02-workloads/L38-manual-schedule-nodename/` | ⬜ Not Started |
| L39 | Disable Scheduler, Observe Pod Pending | 02-workloads | 🔴 Exam-realistic | 8 min | `manifests/02-workloads/L39-disable-scheduler/` | ⬜ Not Started |
| L40 | Resource Requests Cause Scheduling Failure | 02-workloads | 🟡 Intermediate | 8 min | `manifests/02-workloads/L40-resource-scheduling-failure/` | ⬜ Not Started |
| L41 | ResourceQuota and LimitRange | 02-workloads | 🟡 Intermediate | 10 min | `manifests/02-workloads/L41-resourcequota-limitrange/` | ⬜ Not Started |
| L42 | Horizontal Pod Autoscaler on CPU | 02-workloads | 🟡 Intermediate | 15 min | `manifests/02-workloads/L42-hpa-cpu/` | ⬜ Not Started |
| L43 | ClusterIP Service: Pod-to-Pod Communication | 03-services-networking | 🟢 Foundational | 6 min | `manifests/03-services-networking/L43-clusterip-pod-to-pod/` | ⬜ Not Started |
| L44 | NodePort Service: External Access | 03-services-networking | 🟢 Foundational | 6 min | `manifests/03-services-networking/L44-nodeport-external/` | ⬜ Not Started |
| L45 | LoadBalancer in kind (Cloud-Provider-Kind / MetalLB) | 03-services-networking | 🟢 Foundational | 15 min | `manifests/03-services-networking/L45-loadbalancer-kind/` | ⬜ Not Started |
| L46 | Headless Service for StatefulSet, Verify DNS | 03-services-networking | 🟢 Foundational | 10 min | `manifests/03-services-networking/L46-headless-statefulset-dns/` | ⬜ Not Started |
| L47 | ExternalName Service | 03-services-networking | 🟢 Foundational | 5 min | `manifests/03-services-networking/L47-externalname-service/` | ⬜ Not Started |
| L48 | Debug "Service Exists But No Endpoints" | 03-services-networking | 🟢 Foundational | 10 min | `manifests/03-services-networking/L48-debug-no-endpoints/` | ⬜ Not Started |
| L49 | nginx-ingress: Two Services on Different Paths | 03-services-networking | 🟡 Intermediate | 15 min | `manifests/03-services-networking/L49-ingress-multipath/` | ⬜ Not Started |
| L50 | Host-Based Ingress Routing | 03-services-networking | 🟡 Intermediate | 10 min | `manifests/03-services-networking/L50-ingress-host-routing/` | ⬜ Not Started |
| L51 | Ingress TLS Termination (Self-Signed Cert) | 03-services-networking | 🟡 Intermediate | 12 min | `manifests/03-services-networking/L51-ingress-tls-self-signed/` | ⬜ Not Started |
| L52 | NetworkPolicy: Default-Deny-All in a Namespace | 03-services-networking | 🔴 Exam-realistic | 5 min | `manifests/03-services-networking/L52-netpol-default-deny/` | ⬜ Not Started |
| L53 | NetworkPolicy: Frontend → Backend Only | 03-services-networking | 🔴 Exam-realistic | 10 min | `manifests/03-services-networking/L53-netpol-frontend-backend/` | ⬜ Not Started |
| L54 | NetworkPolicy: Egress to External CIDR | 03-services-networking | 🔴 Exam-realistic | 10 min | `manifests/03-services-networking/L54-netpol-egress-cidr/` | ⬜ Not Started |
| L55 | Debug a Connection Failure (NetworkPolicy) | 03-services-networking | 🔴 Exam-realistic | 12 min | `manifests/03-services-networking/L55-netpol-debug-block/` | ⬜ Not Started |
| L56 | Inspect CoreDNS, Trace a Pod's DNS Query | 03-services-networking | 🟡 Intermediate | 10 min | `manifests/03-services-networking/L56-coredns-trace-query/` | ⬜ Not Started |
| L57 | Custom DNS Entry via CoreDNS ConfigMap | 03-services-networking | 🟡 Intermediate | 12 min | `manifests/03-services-networking/L57-coredns-custom-entry/` | ⬜ Not Started |
| L58 | Gateway API: Gateway + HTTPRoute | 03-services-networking | 🟡 Intermediate | 15 min | `manifests/03-services-networking/L58-gateway-api-basic/` | ⬜ Not Started |
| L59 | Gateway API vs Ingress: Same Use Case, Compare | 03-services-networking | 🟡 Intermediate | 10 min | `manifests/03-services-networking/L59-gateway-vs-ingress/` | ⬜ Not Started |
| L60 | emptyDir Volume Shared Between Containers | 04-storage | 🟢 Foundational | 5 min | `manifests/04-storage/L60-emptydir-shared/` | ⬜ Not Started |
| L61 | hostPath Volume — and Why It's Bad in Production | 04-storage | 🟢 Foundational | 5 min | `manifests/04-storage/L61-hostpath-and-why-its-bad/` | ⬜ Not Started |
| L62 | Static PV + PVC + Pod | 04-storage | 🟡 Intermediate | 12 min | `manifests/04-storage/L62-static-pv-pvc/` | ⬜ Not Started |
| L63 | Dynamic Provisioning with Default StorageClass | 04-storage | 🟡 Intermediate | 8 min | `manifests/04-storage/L63-dynamic-provisioning-default-sc/` | ⬜ Not Started |
| L64 | Reclaim Policies: Retain vs Delete | 04-storage | 🟡 Intermediate | 15 min | `manifests/04-storage/L64-reclaim-policies/` | ⬜ Not Started |
| L65 | Online PVC Resize | 04-storage | 🟡 Intermediate | 10 min | `manifests/04-storage/L65-resize-pvc-online/` | ⬜ Not Started |
| L66 | Multiple StorageClasses with Different Defaults | 04-storage | 🟡 Intermediate | 8 min | `manifests/04-storage/L66-multiple-storageclasses/` | ⬜ Not Started |
| L67 | StatefulSet with volumeClaimTemplates | 04-storage | 🔴 Exam-realistic | 15 min | `manifests/04-storage/L67-statefulset-volumeclaimtemplates/` | ⬜ Not Started |
| L68 | Delete a StatefulSet Pod, PVC Stays | 04-storage | 🔴 Exam-realistic | 8 min | `manifests/04-storage/L68-statefulset-pod-delete-pvc-stable/` | ⬜ Not Started |
| L69 | Pod Stuck Pending — Diagnose Cause | 06-troubleshooting | 🟡 Intermediate | 10 min | `manifests/06-troubleshooting/L69-pod-pending-diagnose/` | ⬜ Not Started |
| L70 | CrashLoopBackOff: Logs of the Crashed Container | 06-troubleshooting | 🟡 Intermediate | 8 min | `manifests/06-troubleshooting/L70-crashloopbackoff-logs-previous/` | ⬜ Not Started |
| L71 | ImagePullBackOff: Wrong Image / Auth | 06-troubleshooting | 🟡 Intermediate | 10 min | `manifests/06-troubleshooting/L71-imagepullbackoff/` | ⬜ Not Started |
| L72 | Pod Running but App Broken — `kubectl exec` Debug | 06-troubleshooting | 🟡 Intermediate | 10 min | `manifests/06-troubleshooting/L72-exec-debug-running-pod/` | ⬜ Not Started |
| L73 | OOMKilled — Diagnose and Fix Limits | 06-troubleshooting | 🟡 Intermediate | 8 min | `manifests/06-troubleshooting/L73-oomkilled-fix-limits/` | ⬜ Not Started |
| L74 | Service Unreachable — No Endpoints | 06-troubleshooting | 🔴 Exam-realistic | 10 min | `manifests/06-troubleshooting/L74-service-no-endpoints-trouble/` | ⬜ Not Started |
| L75 | DNS Lookup Failing in a Pod | 06-troubleshooting | 🔴 Exam-realistic | 12 min | `manifests/06-troubleshooting/L75-dns-failure/` | ⬜ Not Started |
| L76 | NetworkPolicy Blocking Legitimate Traffic | 06-troubleshooting | 🔴 Exam-realistic | 12 min | `manifests/06-troubleshooting/L76-netpol-blocking-legit-traffic/` | ⬜ Not Started |
| L77 | Ingress Returns 503 — Backend or Ingress? | 06-troubleshooting | 🔴 Exam-realistic | 12 min | `manifests/06-troubleshooting/L77-ingress-503/` | ⬜ Not Started |
| L78 | Node NotReady — Walk the Diagnosis Tree | 06-troubleshooting | 🔴 Exam-realistic | 15 min | `manifests/06-troubleshooting/L78-node-notready/` | ⬜ Not Started |
| L79 | Control Plane Component Down — Fix via Static Pod Manifest | 06-troubleshooting | 🔴 Exam-realistic | 15 min | `manifests/06-troubleshooting/L79-control-plane-static-pod-fix/` | ⬜ Not Started |
| L80 | kubelet Won't Start — Read journald Logs | 06-troubleshooting | 🔴 Exam-realistic | 12 min | `manifests/06-troubleshooting/L80-kubelet-config-debug/` | ⬜ Not Started |
| L81 | Certificate Expired — Renew with kubeadm | 06-troubleshooting | 🔴 Exam-realistic | 15 min | `manifests/06-troubleshooting/L81-cert-expired-renew/` | ⬜ Not Started |
| L82 | Deployment Scaled But No Pods — ReplicaSet/Quota Issues | 06-troubleshooting | 🟡 Intermediate | 10 min | `manifests/06-troubleshooting/L82-deploy-no-pods-quota/` | ⬜ Not Started |
| L83 | HPA Not Scaling — metrics-server / Requests / Thresholds | 06-troubleshooting | 🟡 Intermediate | 12 min | `manifests/06-troubleshooting/L83-hpa-not-scaling/` | ⬜ Not Started |
| L84 | Stuck Rolling Update — Failed Readiness Probe | 06-troubleshooting | 🟡 Intermediate | 10 min | `manifests/06-troubleshooting/L84-rolling-update-stuck-probe/` | ⬜ Not Started |
| L85 | Aggregate Logs from a Whole Namespace | 06-troubleshooting | 🟡 Intermediate | 8 min | `manifests/06-troubleshooting/L85-aggregate-logs-namespace/` | ⬜ Not Started |
| L86 | `kubectl top` to Find Resource Hogs | 06-troubleshooting | 🟡 Intermediate | 5 min | `manifests/06-troubleshooting/L86-kubectl-top-resource-hogs/` | ⬜ Not Started |
| L87 | Read kubelet Logs via journalctl | 06-troubleshooting | 🟡 Intermediate | 8 min | `manifests/06-troubleshooting/L87-journalctl-kubelet-debug/` | ⬜ Not Started |

## Progress Tracker

**0 / 87 completed**

Update the Status column as you finish each lab:
- ⬜ Not Started
- 🟦 In Progress
- ✅ Done
- 🔁 Needs Re-drill (if you got stuck or used hints)
