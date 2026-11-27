---
title: New default StorageClass
domain: Storage
weight: 5
minutes: 6
namespaces: sc-test
exclusive: default-sc
---
# Q093 · New default StorageClass

**Context:** `kubectl config use-context kind-cka`

1. Create a StorageClass `local-retain` using provisioner `rancher.io/local-path`, reclaim policy `Retain`, and volume binding mode `WaitForFirstConsumer`.
2. Make `local-retain` the cluster's **only** default StorageClass.
3. Prove it: in namespace `sc-test`, create a PVC `proof` (`100Mi`, `ReadWriteOnce`, **no** storageClassName) and a pod `proof` (image `busybox:1.37`, command `sleep infinity`) that mounts it. The PVC must be bound by `local-retain`.
