# 03 — Services & Networking

Practice scope: Services (ClusterIP, NodePort, LoadBalancer), Endpoints/EndpointSlices,
Ingress (controller install + rules), NetworkPolicies, DNS (CoreDNS),
CNI basics, Gateway API.

Ingress reaches `http://localhost` / `https://localhost` once a controller is installed
on the `ingress-ready=true` control-plane node (see `cluster/kind-cka.yaml`).
