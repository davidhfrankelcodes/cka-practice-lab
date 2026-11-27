---
title: ServiceAccount for a workload
domain: Cluster Architecture
weight: 5
minutes: 6
namespaces: monitoring
---
# Q035 · ServiceAccount for a workload

**Context:** `kubectl config use-context kind-cka`

Deployment `lister` in namespace `monitoring` needs to list pods in its own namespace through the API.

1. Create a ServiceAccount `pod-lister` in `monitoring`.
2. Create a Role `pod-lister` allowing `get` and `list` on pods, and bind it to the ServiceAccount with a RoleBinding `pod-lister`.
3. Update Deployment `lister` to run as ServiceAccount `pod-lister`.

The `default` ServiceAccount must not gain any permissions.
