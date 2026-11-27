---
title: Pending pods: taints
domain: Troubleshooting
weight: 5
minutes: 5
namespaces: maint
exclusive: sched-cka-worker2
---
# Q011 · Pending pods: taints

**Context:** `kubectl config use-context kind-cka`

Node `cka-worker2` has been tainted for maintenance. Deployment `critical` in namespace `maint` must keep running on that node anyway.

Make the pods of `critical` run on `cka-worker2`. **Don't remove or change the taint**, and keep the Deployment's existing node selector.
