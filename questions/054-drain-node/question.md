---
title: Drain a node for maintenance
domain: Cluster Architecture
weight: 4
minutes: 5
namespaces: drain
exclusive: sched-cka-worker2 kubelet-cka-worker2
---
# Q054 · Drain a node for maintenance

**Context:** `kubectl config use-context kind-cka`

Node `cka-worker2` needs maintenance.

Safely evict all workloads from it and leave it unschedulable. DaemonSet pods may stay. The Deployment `web` in namespace `drain` must remain fully available on the other nodes.
