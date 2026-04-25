# Lab L10: Create a Kubeconfig for a New User and Switch Contexts

**Difficulty:** 🟡 Intermediate
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 05-rbac
**CKA Domain:** Cluster Architecture, Installation & Configuration (25%)

## Scenario
Onboard `alice`: generate certs, create a kubeconfig, grant her read access to ns `dev`, and verify she can switch to her context.

## Objectives
- Generate a key+CSR for CN `alice`, group `dev-team`
- Approve via the `CertificateSigningRequest` API; extract the signed cert
- Build `~/cka-lab/alice.kubeconfig` with cluster, user, and context entries
- Bind a Role giving `alice` get/list/watch on pods in ns `dev`
- Run `kubectl --kubeconfig=~/cka-lab/alice.kubeconfig get pods -n dev` as alice and confirm

## Constraints
- No host file edits to the main `~/.kube/config`

## Success Criteria
- Alice can list pods in `dev` but not in `default`
- `kubectl --kubeconfig=alice.kubeconfig auth whoami` shows CN=alice

## Hints (use only if stuck >5 min)
1. `openssl genrsa` + `openssl req -new` to make CSR; base64 it for the CSR object.
2. After approval, `kubectl get csr alice -o jsonpath='{.status.certificate}' | base64 -d` gives the signed cert.
3. Build kubeconfig with `kubectl config set-cluster/set-credentials/set-context --kubeconfig=alice.kubeconfig ...`.

## Stretch Goals
- Bind alice to a ClusterRole instead and let her read across all namespaces
