---
title: CRI: inspect containers with crictl
domain: Cluster Architecture
weight: 4
minutes: 5
namespaces: cri
---
# Q048 · CRI: inspect containers with crictl

**Context:** `kubectl config use-context kind-cka`

Pod `probe-target` in namespace `cri` runs on node `cka-worker`.

Using the container runtime's tools on the node (not kubectl):
1. Write the **container ID** of the pod's `app` container to `answers/048/container-id.txt`.
2. Write the container runtime's name and version (as reported by the runtime) to `answers/048/runtime.txt`.

Reach the node with `ssh cka-worker`.
