---
title: Node NotReady: kubelet configuration
domain: Troubleshooting
weight: 7
minutes: 8
namespaces: 
exclusive: kubelet-cka-worker sched-cka-worker
---
# Q004 · Node NotReady: kubelet configuration

**Context:** `kubectl config use-context kind-cka`

Someone "tidied up" the kubelet configuration on `cka-worker`, and now the node is `NotReady`.

Find the problem in the kubelet's configuration and fix it so the node returns to `Ready`. Don't reinstall anything.

Reach the node with `ssh cka-worker`.
