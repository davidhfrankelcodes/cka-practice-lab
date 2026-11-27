---
title: PVC stuck Pending
domain: Troubleshooting
weight: 5
minutes: 6
namespaces: pvc-fix
---
# Q024 · PVC stuck Pending

**Context:** `kubectl config use-context kind-cka`

In namespace `pvc-fix`, PersistentVolumeClaim `data` is `Pending`, so pod `writer` can't start.

Fix it so `data` is bound using the **cluster's default StorageClass**, requesting the same size as before, and pod `writer` is running with the claim mounted at the same path. Keep the names `data` and `writer`.
