---
title: Deployment with a zero-downtime rollout
domain: Workloads & Scheduling
weight: 4
minutes: 5
namespaces: deploy-strat
---
# Q076 · Deployment with a zero-downtime rollout

**Context:** `kubectl config use-context kind-cka`

In namespace `deploy-strat`:

1. Create a Deployment `api` with image `nginx:1.27` and **4 replicas**, whose rolling updates add at most **1** extra pod at a time and never take a pod down before its replacement is ready (**0 unavailable**).
2. Then update it to image `nginx:1.28` as a rolling update.
