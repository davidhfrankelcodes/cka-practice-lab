---
title: Dynamic provisioning
domain: Storage
weight: 3
minutes: 4
namespaces: dyn
---
# Q092 · Dynamic provisioning

**Context:** `kubectl config use-context kind-cka`

In namespace `dyn`:

1. Create a PersistentVolumeClaim `cache-data` requesting `300Mi` with access mode `ReadWriteOnce`, using the cluster's default StorageClass.
2. Create a Deployment `cache` (image `redis:7.4`, 1 replica) that mounts the claim at `/data`.
