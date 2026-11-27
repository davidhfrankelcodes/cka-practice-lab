---
title: Kustomize: production overlay
domain: Cluster Architecture
weight: 6
minutes: 7
namespaces: kust-prod
---
# Q044 · Kustomize: production overlay

**Context:** `kubectl config use-context kind-cka`

A Kustomize base for the `web` application is in `answers/044/base`.

Create an overlay in `answers/044/overlays/prod` that, on top of the base:
- deploys into namespace `kust-prod`
- runs **3 replicas** of Deployment `web`
- uses image `nginx:1.28`
- adds the label `env: prod` to all resources

Apply the overlay to the cluster with kubectl.
