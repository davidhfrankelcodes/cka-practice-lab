---
title: NetworkPolicy: default deny ingress
domain: Services & Networking
weight: 3
minutes: 3
namespaces: secure secure-client
---
# Q059 · NetworkPolicy: default deny ingress

**Context:** `kubectl config use-context kind-cka`

Namespace `secure` must not accept any incoming traffic unless a later policy allows it.

Create a NetworkPolicy `deny-all-ingress` in `secure` that blocks **all ingress** to every pod in the namespace. Outgoing traffic from `secure` must keep working.
