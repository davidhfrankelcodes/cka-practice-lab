---
title: Renew the API server certificate
domain: Cluster Architecture
weight: 6
minutes: 8
namespaces: 
exclusive: control-plane
---
# Q038 · Renew the API server certificate

**Context:** `kubectl config use-context kind-cka`

The security team wants the kube-apiserver serving certificate renewed now.

1. On `cka-control-plane`, check the expiry of all kubeadm-managed certificates and save the output to `/opt/certs-before.txt` on that node.
2. Renew **only** the `apiserver` certificate using kubeadm.
3. Make sure the running API server actually serves the new certificate.

Reach the node with `ssh cka-control-plane`.
