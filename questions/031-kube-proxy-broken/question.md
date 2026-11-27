---
title: kube-proxy crashing
domain: Troubleshooting
weight: 6
minutes: 7
namespaces: 
exclusive: kube-proxy
---
# Q031 · kube-proxy crashing

**Context:** `kubectl config use-context kind-cka`

The `kube-proxy` pods in `kube-system` are crashing, so new Services won't be routable.

Find the cause and fix it so all `kube-proxy` pods are running and ready.
