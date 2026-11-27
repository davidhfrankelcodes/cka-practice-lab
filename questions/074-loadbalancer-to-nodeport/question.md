---
title: LoadBalancer stuck Pending
domain: Services & Networking
weight: 3
minutes: 4
namespaces: lb
---
# Q074 · LoadBalancer stuck Pending

**Context:** `kubectl config use-context kind-cka`

Service `public` in namespace `lb` is of type LoadBalancer, and its external IP has been `<pending>` for days: this cluster has no load-balancer integration.

Change the Service to type **NodePort** with node port **31080**, keeping its port (80). The app must be reachable on port 31080 of any node.
