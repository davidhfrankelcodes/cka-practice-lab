---
title: Projected volume
domain: Storage
weight: 5
minutes: 6
namespaces: projected
---
# Q099 · Projected volume

**Context:** `kubectl config use-context kind-cka`

In namespace `projected` there's a ConfigMap `app-cfg` (key `app.properties`) and a Secret `app-sec` (key `api-key`).

Create a pod `app` (image `busybox:1.37`, command `sleep infinity`, label `tier=backend`) with a **single** volume mounted at `/etc/app` that contains:
- `/etc/app/app.properties` from the ConfigMap
- `/etc/app/api-key` from the Secret
- `/etc/app/labels` with the pod's own labels
