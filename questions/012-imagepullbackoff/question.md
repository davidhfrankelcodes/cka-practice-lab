---
title: ImagePullBackOff
domain: Troubleshooting
weight: 3
minutes: 3
namespaces: frontend
---
# Q012 · ImagePullBackOff

**Context:** `kubectl config use-context kind-cka`

The Deployment `frontend` in namespace `frontend` never becomes available.

Find the cause and fix it. The Deployment should run nginx version `1.27` from Docker Hub's official image.
