---
title: Pods never Ready: readiness probe
domain: Troubleshooting
weight: 5
minutes: 5
namespaces: ready
---
# Q021 · Pods never Ready: readiness probe

**Context:** `kubectl config use-context kind-cka`

The Service `catalog` in namespace `ready` has no endpoints. The `catalog` Deployment's pods are `Running`, but they never become `Ready`.

Fix the Deployment's readiness probe so it checks the port the container actually serves on. Keep a readiness probe in place.
