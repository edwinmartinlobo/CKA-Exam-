#!/usr/bin/env bash
# Bring up the kind CKA cluster. Idempotent: if a cluster named "cka"
# already exists, this exits early and tells you to run down.sh first.
set -euo pipefail

CLUSTER_NAME="cka"
CONFIG_FILE="$(cd "$(dirname "$0")" && pwd)/kind-cka.yaml"

# Ensure the container runtime is reachable before kind tries to use it.
if ! docker info >/dev/null 2>&1; then
  echo "Docker daemon not reachable. Start Colima with: colima start" >&2
  exit 1
fi

if kind get clusters 2>/dev/null | grep -qx "${CLUSTER_NAME}"; then
  echo "kind cluster '${CLUSTER_NAME}' already exists. Run down.sh first to rebuild." >&2
  exit 0
fi

echo "==> Creating kind cluster '${CLUSTER_NAME}' from ${CONFIG_FILE}"
kind create cluster --name "${CLUSTER_NAME}" --config "${CONFIG_FILE}" --wait 120s

echo "==> Switching kubectl context to kind-${CLUSTER_NAME}"
kubectl config use-context "kind-${CLUSTER_NAME}"

echo "==> Cluster nodes:"
kubectl get nodes -o wide
