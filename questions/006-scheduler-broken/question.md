---
title: Control plane: pods stuck Pending
domain: Troubleshooting
weight: 7
minutes: 8
namespaces: sched
exclusive: control-plane
---
# Q006 · Control plane: pods stuck Pending

**Context:** `kubectl config use-context kind-cka`

In namespace `sched`, the pods of Deployment `web` have been `Pending` since they were created. The nodes are healthy and have plenty of capacity.

Find the cause and fix it so that all replicas of `web` are running. Don't modify the Deployment.
