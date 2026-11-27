---
title: PVC won't bind to the prepared volume
domain: Storage
weight: 5
minutes: 6
namespaces: access
---
# Q097 · PVC won't bind to the prepared volume

**Context:** `kubectl config use-context kind-cka`

An administrator prepared PersistentVolume `shared-pv` for the app in namespace `access`, but PVC `shared-claim` stays `Pending` and pod `reader` can't start.

Make `shared-claim` bind to `shared-pv`, and get `reader` running. Don't change the PersistentVolume.
