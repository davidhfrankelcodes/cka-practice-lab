---
title: Control plane: API server down
domain: Troubleshooting
weight: 8
minutes: 10
namespaces: 
exclusive: control-plane
---
# Q005 · Control plane: API server down

**Context:** `kubectl config use-context kind-cka`

`kubectl` suddenly can't reach the cluster: commands fail with `connection refused` or time out.

A change was made to the kube-apiserver on `cka-control-plane`. Find it and fix it so the API server comes back and `kubectl get nodes` works again.

Reach the node with `ssh cka-control-plane`. `kubectl` won't help you here; use the node's own tools.
