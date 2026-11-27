---
title: Pod anti-affinity
domain: Workloads & Scheduling
weight: 5
minutes: 6
namespaces: spread
exclusive: sched-cka-worker2
---
# Q083 · Pod anti-affinity

**Context:** `kubectl config use-context kind-cka`

Create a Deployment `cache` in namespace `spread` (image `redis:7.4`, **2 replicas**) where no two `cache` pods may ever run on the same node.

Use pod anti-affinity with the node hostname as topology. Then scale the Deployment to **3** replicas and observe what happens to the third pod. Leave it at 3 replicas.
