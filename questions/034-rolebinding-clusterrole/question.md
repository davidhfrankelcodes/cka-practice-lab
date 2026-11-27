---
title: RBAC: reuse a ClusterRole in one namespace
domain: Cluster Architecture
weight: 3
minutes: 3
namespaces: qa
---
# Q034 · RBAC: reuse a ClusterRole in one namespace

**Context:** `kubectl config use-context kind-cka`

User `bob` needs read-only access to namespace `qa` and nowhere else.

Create a RoleBinding `bob-view` in `qa` that grants `bob` the built-in ClusterRole `view`. Don't create any new Roles or ClusterRoles.
