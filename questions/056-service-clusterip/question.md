---
title: Expose a Deployment internally
domain: Services & Networking
weight: 3
minutes: 3
namespaces: net-expose
---
# Q056 · Expose a Deployment internally

**Context:** `kubectl config use-context kind-cka`

Deployment `api` in namespace `net-expose` runs a web server on port 80.

Create a ClusterIP Service `api-svc` so that other pods reach it at `http://api-svc:8080`.
