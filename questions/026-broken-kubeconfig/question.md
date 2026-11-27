---
title: Broken kubeconfig
domain: Troubleshooting
weight: 4
minutes: 4
namespaces: 
---
# Q026 · Broken kubeconfig

**Context:** `kubectl config use-context kind-cka`

A colleague sent you the kubeconfig `answers/026/admin.kubeconfig`, but `kubectl --kubeconfig answers/026/admin.kubeconfig get nodes` fails.

Fix **that file** so the command works against this cluster.
