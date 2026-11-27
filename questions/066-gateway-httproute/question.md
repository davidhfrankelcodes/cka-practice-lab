---
title: Gateway API: Gateway and HTTPRoute
domain: Services & Networking
weight: 5
minutes: 6
namespaces: gw
---
# Q066 · Gateway API: Gateway and HTTPRoute

**Context:** `kubectl config use-context kind-cka`

The Gateway API CRDs are installed, along with a GatewayClass `cka-gateway`.

In namespace `gw`:
1. Create a Gateway `web-gw` using GatewayClass `cka-gateway`, with one listener named `http` for protocol HTTP on port 80.
2. Create an HTTPRoute `web-route` attached to `web-gw` for hostname `web.example.com` that sends requests with path prefix `/` to Service `web` on port 80.

No gateway controller runs in this lab; the objects themselves are graded.
