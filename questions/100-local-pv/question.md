---
title: Local PersistentVolume with node affinity
domain: Storage
weight: 7
minutes: 9
namespaces: local-pv
exclusive: sched-cka-worker2
---
# Q100 · Local PersistentVolume with node affinity

**Context:** `kubectl config use-context kind-cka`

Node `cka-worker2` has a fast local disk mounted at `/mnt/fast-disk`.

1. Create a StorageClass `local-storage` with **no dynamic provisioner** and volume binding mode `WaitForFirstConsumer`.
2. Create a PersistentVolume `fast-local` (`1Gi`, `ReadWriteOnce`, class `local-storage`) of type **local** for path `/mnt/fast-disk`, usable only on `cka-worker2`.
3. In namespace `local-pv`, create a PVC `fast-claim` (`1Gi`, class `local-storage`) and a pod `db` (image `redis:7.4`) mounting it at `/data`.

The pod must end up on `cka-worker2` because of the volume, not because of a node selector on the pod.
