---
title: Dedicate a node with taints
domain: Workloads & Scheduling
weight: 5
minutes: 6
namespaces: dedicated
exclusive: sched-cka-worker
---
# Q084 · Dedicate a node with taints

**Context:** `kubectl config use-context kind-cka`

Node `cka-worker` is to be reserved for machine-learning workloads.

1. Taint `cka-worker` with key `dedicated`, value `ml`, effect `NoSchedule`.
2. Create a Deployment `trainer` in namespace `dedicated` (image `busybox:1.37`, command `sleep infinity`, 1 replica) that tolerates this taint **and** only runs on `cka-worker`.
