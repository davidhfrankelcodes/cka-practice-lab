---
title: Rollout with a recorded change cause
domain: Workloads & Scheduling
weight: 4
minutes: 5
namespaces: rollout-ops
---
# Q090 · Rollout with a recorded change cause

**Context:** `kubectl config use-context kind-cka`

Deployment `web` in namespace `rollout-ops` runs `nginx:1.27`.

1. Update it to `nginx:1.28`, recording the change cause `upgrade to 1.28` so it shows up in the rollout history.
2. Scale it to **5** replicas.
3. Save the Deployment's rollout history to `answers/090/history.txt`.
