---
title: PriorityClass
domain: Workloads & Scheduling
weight: 4
minutes: 5
namespaces: prio
---
# Q085 · PriorityClass

**Context:** `kubectl config use-context kind-cka`

1. Create a PriorityClass `critical-batch` with value `100000`. It must **not** be the cluster's global default.
2. Create a Deployment `batch` in namespace `prio` (image `busybox:1.37`, command `sleep infinity`) whose pods use this PriorityClass.
