# CKA Lab Cheat Sheet

Local Kubernetes practice environment on macOS / Apple Silicon.
Cluster: kind v0.31.0 → Kubernetes **v1.35.0** (1 control-plane + 2 workers).
Container runtime: Colima (Linux VM, 4 CPU / 6 GB RAM / 60 GB disk).
Ingress: ports 80 + 443 forwarded from the control-plane node to your laptop.

## Cluster lifecycle

```bash
# bring everything up from cold
colima start                               # if VM is not running
~/cka-lab/cluster/up.sh                    # ~30s once the node image is cached

# tear down + rebuild (full nuke takes <2 min)
~/cka-lab/cluster/down.sh && ~/cka-lab/cluster/up.sh

# stop the VM at the end of the day (frees ~6 GB RAM)
colima stop
```

## Aliases & exam-critical exports (in `~/.zshrc`)

| Form              | Meaning                                                    |
|-------------------|------------------------------------------------------------|
| `k`               | `kubectl` (with completion)                                |
| `$do`             | `--dry-run=client -o yaml` — generate manifests fast       |
| `$now`            | `--grace-period=0 --force` — instant pod delete            |
| `kgp/kgs/kgd`     | get pods/services/deployments                              |
| `kctx` / `kns`    | `kubectx` / `kubens` — switch context / namespace          |

Examples:

```bash
k run nginx --image=nginx $do > pod.yaml
k create deploy web --image=nginx --replicas=3 $do > deploy.yaml
k delete pod stuck $now
```

## etcd backup/restore (CKA exam topic)

`etcdctl` is installed locally (`/opt/homebrew/bin/etcdctl`) for syntax practice.
On kind, two notes that differ from the exam:

- The kind **node** image (`cka-control-plane` container) doesn't ship `etcdctl`.
- The **etcd static pod** has `etcdctl` but uses a distroless image — no `sh`, so
  invoke `etcdctl` directly with `kubectl exec --` (no shell wrapper).

Pattern:

```bash
# snapshot — no shell, no env var; v3 is default in etcd 3.4+
k -n kube-system exec etcd-cka-control-plane -- etcdctl snapshot save /var/lib/etcd/snap.db \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key

# verify — etcd 3.6 moved `snapshot status` and `snapshot restore` to `etcdutl`.
# The exam (currently on older etcd) may still accept `etcdctl snapshot status`;
# know both forms.
k -n kube-system exec etcd-cka-control-plane -- etcdutl snapshot status \
  /var/lib/etcd/snap.db --write-out=table

# pull the file to your laptop (use the node container, which has a shell)
docker cp cka-control-plane:/var/lib/etcd/snap.db ~/cka-lab/snap.db
```

In the real CKA exam etcd runs on the underlying VM, so you'd `ssh` to the
control-plane node and run `etcdctl` from a regular shell — same flags, same paths,
and `ETCDCTL_API=3` is the explicit form you'll see in study material.

## Ingress practice

```bash
# install ingress-nginx tuned for the kind ingress-ready node
k apply -f https://kind.sigs.k8s.io/examples/ingress/deploy-ingress-nginx.yaml
k -n ingress-nginx wait --for=condition=ready pod -l app.kubernetes.io/component=controller --timeout=180s
# now any Ingress with host: localhost (or path-only) is reachable at http://localhost
```

## Recovery: "if X breaks, do Y"

| Symptom                                                | Fix                                                                                                 |
|--------------------------------------------------------|-----------------------------------------------------------------------------------------------------|
| `docker: Cannot connect to the Docker daemon`          | `colima start` (VM is stopped)                                                                      |
| `up.sh` says cluster already exists                    | `~/cka-lab/cluster/down.sh` then re-run `up.sh`                                                     |
| Nodes stuck `NotReady` >90s                            | `kubectl describe node <name>` → look for CNI/kubelet errors. Nuke: `down.sh && up.sh`              |
| Pods stuck `Pending` with no events                    | `k get events -A --sort-by=.lastTimestamp \| tail`                                                  |
| `kubectl` very slow, kind containers exited            | `colima status` then `colima restart`                                                               |
| Wrong context (e.g. talking to minikube)               | `kubectl config use-context kind-cka` (or `kctx kind-cka`)                                          |
| Ingress `localhost:80` returns connection refused      | Ingress controller pod not Ready yet, or another process owns port 80 — `lsof -nP -iTCP:80`         |
| Ran out of VM disk / OOM during heavy practice         | `colima stop && colima delete && colima start --cpu 4 --memory 8 --disk 80 --vm-type vz`            |
| etcd snapshot fails with cert error                    | Confirm you're inside `cka-control-plane`, not on the host. Paths under `/etc/kubernetes/pki/etcd/` |
| Want to reset just one node                            | `docker restart cka-worker` (kind nodes are containers)                                             |

## Layout

```
~/cka-lab/
  cluster/      kind-cka.yaml, up.sh, down.sh
  manifests/    01-pods .. 07-cluster-admin (one folder per CKA topic)
  notes/        markdown notes per topic
  README.md     this file
```

## Versions pinned

- kind v0.31.0 with `kindest/node:v1.35.0@sha256:452d707d…`  (digest in `cluster/kind-cka.yaml`)
- kubectl v1.36.0 (one minor newer than server — within supported skew)
