---
title: Pending pods: resource requests
domain: Troubleshooting
weight: 4
minutes: 4
namespaces: capacity
---
# Q009 · Pending pods: resource requests

**Context:** `kubectl config use-context kind-cka`

The pods of Deployment `analytics` in namespace `capacity` are stuck in `Pending`.

Find out why. Change the Deployment so that **each container requests `100m` CPU**, leaving every other setting (including the memory request) as it is. Both replicas must be running.
