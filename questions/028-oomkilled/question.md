---
title: Restarting pods: OOMKilled
domain: Troubleshooting
weight: 5
minutes: 5
namespaces: oom
---
# Q028 · Restarting pods: OOMKilled

**Context:** `kubectl config use-context kind-cka`

The pod of Deployment `cache` in namespace `oom` keeps restarting.

Find out why. Then give the `cache` container a memory **request of `64Mi`** and a memory **limit of `128Mi`**, so it runs stably.
