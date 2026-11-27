---
title: ResourceQuota and LimitRange
domain: Cluster Architecture
weight: 5
minutes: 6
namespaces: team-a
---
# Q055 · ResourceQuota and LimitRange

**Context:** `kubectl config use-context kind-cka`

Put guard rails on namespace `team-a`:

1. A ResourceQuota `team-a-quota` limiting the namespace to **5 pods**, **1 CPU** and **1Gi** of total requests, and **2 CPU** and **2Gi** of total limits.
2. A LimitRange `defaults` that gives containers without explicit resources a default **request** of `100m` CPU / `128Mi` memory and a default **limit** of `200m` CPU / `256Mi` memory.
3. Create a pod `probe` (image `nginx:1.27`, no resources set) in `team-a` and confirm it received the defaults.
