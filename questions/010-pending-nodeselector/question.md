---
title: Pending pods: node selector
domain: Troubleshooting
weight: 4
minutes: 4
namespaces: ssd
exclusive: sched-cka-worker2
---
# Q010 · Pending pods: node selector

**Context:** `kubectl config use-context kind-cka`

Deployment `db-cache` in namespace `ssd` is meant to run on the node with fast local disks, `cka-worker2`, but its pods are `Pending`.

Fix this **without modifying the Deployment**. The pods must end up running on `cka-worker2`.
