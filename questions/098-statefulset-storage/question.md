---
title: StatefulSet with per-pod storage
domain: Storage
weight: 6
minutes: 7
namespaces: sts-storage
---
# Q098 · StatefulSet with per-pod storage

**Context:** `kubectl config use-context kind-cka`

In namespace `sts-storage`, create:

1. A headless Service `kv` on port 6379 for pods labelled `app=kv`.
2. A StatefulSet `kv` (image `redis:7.4`, **2 replicas**, governed by Service `kv`) where **each pod gets its own** `100Mi` `ReadWriteOnce` volume from the default StorageClass, mounted at `/data`. Name the volume claim template `data`.
