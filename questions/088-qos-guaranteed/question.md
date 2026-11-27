---
title: Guaranteed QoS class
domain: Workloads & Scheduling
weight: 4
minutes: 4
namespaces: qos
---
# Q088 · Guaranteed QoS class

**Context:** `kubectl config use-context kind-cka`

The pods of Deployment `ledger` in namespace `qos` are among the first to be evicted when a node runs short of memory.

Change the Deployment so its pods get the **Guaranteed** QoS class, with **200m** CPU and **128Mi** memory.
