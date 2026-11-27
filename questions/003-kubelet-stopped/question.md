---
title: Node NotReady: kubelet stopped
domain: Troubleshooting
weight: 4
minutes: 4
namespaces: 
exclusive: kubelet-cka-worker sched-cka-worker
---
# Q003 · Node NotReady: kubelet stopped

**Context:** `kubectl config use-context kind-cka`

Node `cka-worker` reports `NotReady` and no new pods are being scheduled to it.

Bring the node back to `Ready`. Your fix must survive a reboot of the node.

Reach the node with `ssh cka-worker`.
