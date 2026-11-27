---
title: Helm: roll back a bad upgrade
domain: Cluster Architecture
weight: 4
minutes: 4
namespaces: helm-shop
---
# Q041 · Helm: roll back a bad upgrade

**Context:** `kubectl config use-context kind-cka`

The Helm release `shop` in namespace `helm-shop` was just upgraded, and the new version doesn't start.

Using Helm, roll the release back to the revision that was working.
