---
title: Pending pods: unschedulable node
domain: Troubleshooting
weight: 3
minutes: 3
namespaces: reports
exclusive: sched-cka-worker2
---
# Q023 · Pending pods: unschedulable node

**Context:** `kubectl config use-context kind-cka`

Deployment `reports` in namespace `reports` must run on `cka-worker2`, but its pod is `Pending`. Maintenance on that node finished yesterday.

Get the pod running on `cka-worker2` without changing the Deployment.
