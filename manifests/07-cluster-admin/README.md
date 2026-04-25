# 07 — Cluster Administration

Practice scope: cluster upgrade (kubeadm), etcd backup & restore, node maintenance
(cordon/drain/uncordon), certificate management, kubeconfig manipulation,
cluster component troubleshooting (kube-apiserver, controller-manager, scheduler, kubelet).

etcd snapshot — see the top-level README for the full kind-specific pattern
(`kubectl exec` into the etcd static pod with no shell wrapper).
Note for kind/etcd 3.6: `snapshot save` is `etcdctl`, but `snapshot status` and
`snapshot restore` moved to `etcdutl`.
