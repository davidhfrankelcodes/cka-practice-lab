---
title: Join command for a new worker
domain: Cluster Architecture
weight: 4
minutes: 4
namespaces: 
---
# Q039 · Join command for a new worker

**Context:** `kubectl config use-context kind-cka`

A new worker node will be added to the cluster later today.

On `cka-control-plane`, create a new bootstrap token that expires after **2 hours** and write the complete `kubeadm join` command a worker would run to `answers/039/join.sh` (on your machine).

Reach the node with `ssh cka-control-plane`.
