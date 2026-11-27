---
title: Static pod not starting
domain: Troubleshooting
weight: 5
minutes: 6
namespaces: 
---
# Q025 · Static pod not starting

**Context:** `kubectl config use-context kind-cka`

A static pod named `static-web` (image `nginx:1.27`) is supposed to run on node `cka-worker`, and its manifest has already been placed on the node. The pod doesn't show up in the cluster.

Make `static-web` run on `cka-worker`. Reach the node with `ssh cka-worker`.
