---
title: Control plane: etcd won't start
domain: Troubleshooting
weight: 8
minutes: 10
namespaces: 
exclusive: control-plane
---
# Q027 · Control plane: etcd won't start

**Context:** `kubectl config use-context kind-cka`

The cluster is down: `kubectl` can't connect. The kube-apiserver on `cka-control-plane` keeps restarting, but it isn't the component at fault.

Find the root cause and fix it so the cluster is fully working again.

Reach the node with `ssh cka-control-plane`.
