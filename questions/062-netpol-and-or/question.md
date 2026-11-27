---
title: NetworkPolicy: namespace AND pod selector
domain: Services & Networking
weight: 7
minutes: 8
namespaces: payments partners partners-untrusted
---
# Q062 · NetworkPolicy: namespace AND pod selector

**Context:** `kubectl config use-context kind-cka`

Pods labelled `app=api` in namespace `payments` may only be called by partner gateways.

Create a NetworkPolicy `allow-partner-gateways` in `payments` that allows ingress to the `app=api` pods on TCP port 80 **only** from pods labelled `role=gateway` that **also** run in a namespace labelled `access=payments`.

- `partners` (labelled `access=payments`) has pods `gateway` (`role=gateway`) and `other` (`role=other`)
- `partners-untrusted` (no label) has a pod `gateway` (`role=gateway`)

Only `partners/gateway` may get through.
