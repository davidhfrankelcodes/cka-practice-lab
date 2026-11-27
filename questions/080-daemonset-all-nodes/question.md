---
title: DaemonSet on every node
domain: Workloads & Scheduling
weight: 4
minutes: 5
namespaces: ds
---
# Q080 · DaemonSet on every node

**Context:** `kubectl config use-context kind-cka`

Create a DaemonSet `node-agent` in namespace `ds` (image `busybox:1.37`, command `sleep infinity`) that runs one pod on **every** node in the cluster, **including the control plane**.

Don't remove any taints from the nodes.
