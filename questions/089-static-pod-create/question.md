---
title: Create a static pod
domain: Workloads & Scheduling
weight: 4
minutes: 5
namespaces: 
---
# Q089 · Create a static pod

**Context:** `kubectl config use-context kind-cka`

Create a **static pod** named `node-exporter` on node `cka-worker2` with image `busybox:1.37` running `sleep infinity`.

It must show up in the API as `node-exporter-cka-worker2`.

Reach the node with `ssh cka-worker2`.
