#!/usr/bin/env bash
# Tear down the kind CKA cluster. Safe to run when the cluster doesn't exist.
set -euo pipefail

CLUSTER_NAME="cka"

if kind get clusters 2>/dev/null | grep -qx "${CLUSTER_NAME}"; then
  echo "==> Deleting kind cluster '${CLUSTER_NAME}'"
  kind delete cluster --name "${CLUSTER_NAME}"
else
  echo "kind cluster '${CLUSTER_NAME}' not present; nothing to do."
fi
