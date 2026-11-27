---
title: Gateway API: weighted canary
domain: Services & Networking
weight: 4
minutes: 5
namespaces: canary
---
# Q068 · Gateway API: weighted canary

**Context:** `kubectl config use-context kind-cka`

Namespace `canary` has Services `web-v1` and `web-v2` (port 80) and a Gateway `gw`.

Create an HTTPRoute `web` attached to `gw` for hostname `canary.example.com` that sends **80%** of requests to `web-v1` and **20%** to `web-v2`.
