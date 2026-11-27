---
title: Ingress: path-based routing
domain: Services & Networking
weight: 4
minutes: 5
namespaces: ing
---
# Q064 · Ingress: path-based routing

**Context:** `kubectl config use-context kind-cka`

Namespace `ing` has two Services, `cart` and `checkout`, both on port 80.

Create an Ingress `shop` with ingress class `nginx` for host `shop.example.com` that routes:
- path `/cart` (prefix match) to Service `cart` port 80
- path `/checkout` (prefix match) to Service `checkout` port 80

No ingress controller runs in this lab; the Ingress object itself is graded.
