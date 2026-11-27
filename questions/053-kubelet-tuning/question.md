---
title: Tune the kubelet configuration
domain: Cluster Architecture
weight: 6
minutes: 7
namespaces: 
exclusive: kubelet-cka-worker2
---
# Q053 · Tune the kubelet configuration

**Context:** `kubectl config use-context kind-cka`

Change the kubelet configuration on node `cka-worker2`:

- the node must accept at most **50 pods**
- hard eviction must start when available memory drops below **200Mi**

Use the kubelet's configuration file, not command-line flags. The node must be `Ready` afterwards, running with the new settings.

Reach the node with `ssh cka-worker2`.
