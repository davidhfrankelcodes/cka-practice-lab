---
title: Static PersistentVolume and claim
domain: Storage
weight: 5
minutes: 6
namespaces: storage-static
---
# Q091 · Static PersistentVolume and claim

**Context:** `kubectl config use-context kind-cka`

1. Create a PersistentVolume `pv-logs`: capacity `500Mi`, access mode `ReadWriteOnce`, reclaim policy `Retain`, StorageClass name `manual`, backed by host path `/mnt/logs`.
2. In namespace `storage-static`, create a PersistentVolumeClaim `logs-claim` requesting `500Mi` that binds to `pv-logs`.
3. Create a pod `logger` (image `busybox:1.37`, command `sh -c 'date >> /var/log/app/start.log; sleep infinity'`) mounting the claim at `/var/log/app`.
