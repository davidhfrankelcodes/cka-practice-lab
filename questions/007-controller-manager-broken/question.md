---
title: Control plane: Deployment creates no pods
domain: Troubleshooting
weight: 7
minutes: 8
namespaces: cm
exclusive: control-plane
---
# Q007 · Control plane: Deployment creates no pods

**Context:** `kubectl config use-context kind-cka`

A Deployment `api` was created in namespace `cm` with 2 replicas, but it has no ReplicaSet and no pods. Other Deployments in the cluster aren't scaling either.

Find the broken component and fix it so `api` reaches 2 available replicas.
