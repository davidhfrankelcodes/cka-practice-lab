---
title: RBAC: cluster-wide access for a group
domain: Cluster Architecture
weight: 4
minutes: 4
namespaces: 
---
# Q032 · RBAC: cluster-wide access for a group

**Context:** `kubectl config use-context kind-cka`

Members of the group `auditors` need read-only access to Secrets in **every** namespace.

1. Create a ClusterRole `secret-reader` allowing `get`, `list` and `watch` on secrets.
2. Bind it to the **group** `auditors` with a ClusterRoleBinding `auditors-secret-reader`.

Nothing else should be granted.
