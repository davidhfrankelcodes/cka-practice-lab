---
title: Node affinity
domain: Workloads & Scheduling
weight: 5
minutes: 6
namespaces: affinity
exclusive: sched-cka-worker
---
# Q082 · Node affinity

**Context:** `kubectl config use-context kind-cka`

Nodes with accelerators carry the label `accelerator`. Create a Deployment `gpu-job` in namespace `affinity` (image `nginx:1.27`, 2 replicas) whose pods:

- **must** run on nodes where `accelerator` is `gpu-a` or `gpu-b`
- **prefer** nodes labelled `zone=east` (weight 50)
