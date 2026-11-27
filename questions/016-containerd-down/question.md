---
title: Node NotReady: container runtime
domain: Troubleshooting
weight: 6
minutes: 6
namespaces: 
exclusive: kubelet-cka-worker2 sched-cka-worker2
---
# Q016 · Node NotReady: container runtime

**Context:** `kubectl config use-context kind-cka`

Node `cka-worker2` has gone `NotReady`. The kubelet is running.

Find the cause and fix it. The fix must survive a reboot.

Reach the node with `ssh cka-worker2`.
