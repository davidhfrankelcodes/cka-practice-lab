---
title: Multi-port Service with named ports
domain: Services & Networking
weight: 4
minutes: 5
namespaces: multiport
---
# Q075 · Multi-port Service with named ports

**Context:** `kubectl config use-context kind-cka`

Deployment `app` in namespace `multiport` has two containers: a web server and a metrics exporter. Their container ports are named `http` and `metrics`.

Create a Service `app` with two ports:
- `http`: port 80, targeting the container port **by name** `http`
- `metrics`: port 9113, targeting the container port **by name** `metrics`
