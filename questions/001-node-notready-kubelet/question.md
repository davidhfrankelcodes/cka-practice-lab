---
title: Node NotReady: kubelet won't start
domain: Troubleshooting
weight: 8
minutes: 8
namespaces:
exclusive: kubelet-cka-worker2 sched-cka-worker2
---
# Q001 · Node NotReady: kubelet won't start

**Context:** `kubectl config use-context kind-cka`

Node `cka-worker2` is in the `NotReady` state.

1. Find out why and fix it. The fix must survive a node reboot.
2. Once the node is healthy, create a pod named `q1-pod` in the `default` namespace with image `nginx:1.27`, scheduled **specifically on `cka-worker2`**.

Reach the node with `ssh cka-worker2`.
