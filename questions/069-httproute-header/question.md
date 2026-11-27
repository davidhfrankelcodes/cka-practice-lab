---
title: Gateway API: header-based routing
domain: Services & Networking
weight: 5
minutes: 6
namespaces: headers
---
# Q069 · Gateway API: header-based routing

**Context:** `kubectl config use-context kind-cka`

Namespace `headers` has Services `stable` and `beta` (port 80) and a Gateway `gw`.

Create an HTTPRoute `app` attached to `gw` so that:
- requests carrying the header `X-Env: beta` go to Service `beta`
- all other requests go to Service `stable`
