---
title: RBAC: least-privilege ServiceAccount
domain: Cluster Architecture
weight: 7
minutes: 8
namespaces: ops
---
# Q002 · RBAC: least-privilege ServiceAccount

**Context:** `kubectl config use-context kind-cka`

A ServiceAccount `deployer` exists in namespace `ops`. A CI pipeline uses it to manage application rollouts. Configure it so that it has **exactly** the following permissions and nothing more:

1. Create a **Role** `deployer-role` in namespace `ops` that allows:
   - `get`, `list`, `watch`, `create`, `update`, `patch`, `delete` on **deployments**
   - `get`, `list`, `watch` on **pods**
   - `get` on **pod logs**
2. Bind it to the ServiceAccount with a **RoleBinding** `deployer-rb` in `ops`.
3. The pipeline also needs to see nodes. Create a **ClusterRole** `node-reader` allowing `get`, `list`, `watch` on nodes, and bind it to the ServiceAccount with a **ClusterRoleBinding** `deployer-node-reader`.
4. Make sure `deployer` can't do anything beyond the above, in `ops` or anywhere else.
