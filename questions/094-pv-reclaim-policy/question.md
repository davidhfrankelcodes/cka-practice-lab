---
title: Keep data after the claim is deleted
domain: Storage
weight: 4
minutes: 5
namespaces: reclaim
---
# Q094 · Keep data after the claim is deleted

**Context:** `kubectl config use-context kind-cka`

PVC `important` in namespace `reclaim` was dynamically provisioned with the default reclaim policy, so deleting the claim would destroy the data.

1. Change its PersistentVolume so the volume (and its data) is **kept** when the claim is deleted.
2. Then delete the pod `user` and the PVC `important`, and make sure the PersistentVolume still exists.
