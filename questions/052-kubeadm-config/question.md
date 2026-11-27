---
title: Read the cluster's kubeadm configuration
domain: Cluster Architecture
weight: 3
minutes: 4
namespaces: 
---
# Q052 · Read the cluster's kubeadm configuration

**Context:** `kubectl config use-context kind-cka`

Collect facts about how this cluster was set up with kubeadm. Write each value on its own line, in this order, to `answers/052/cluster.txt`:

1. the Service CIDR
2. the Pod CIDR (pod subnet)
3. the Kubernetes version the control plane was installed with
4. the control plane endpoint (host:port)
