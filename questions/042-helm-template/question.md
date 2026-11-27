---
title: Helm: render manifests without installing
domain: Cluster Architecture
weight: 4
minutes: 4
namespaces: 
---
# Q042 · Helm: render manifests without installing

**Context:** `kubectl config use-context kind-cka`

Before anything is installed, the platform team wants to review the manifests.

Using the chart in `answers/042/webchart`, render the manifests for a release named `preview`, with the Service type set to `NodePort`. Save them to `answers/042/preview.yaml`.

**Don't install anything** into the cluster.
