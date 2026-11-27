---
title: Gateway API: migrate from Ingress
domain: Services & Networking
weight: 7
minutes: 8
namespaces: migrate
---
# Q067 · Gateway API: migrate from Ingress

**Context:** `kubectl config use-context kind-cka`

Namespace `migrate` is moving from Ingress to the Gateway API. The existing Ingress `legacy` must be replaced.

A Gateway `main-gw` already exists in `migrate` with an HTTPS listener named `https` that terminates TLS.

1. Create an HTTPRoute `app-route` attached to listener `https` of `main-gw` that reproduces **all** of the routing in Ingress `legacy` (same hostname, paths, backends and ports).
2. Delete the Ingress `legacy`.
