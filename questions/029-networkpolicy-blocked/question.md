---
title: NetworkPolicy: frontend can't reach backend
domain: Troubleshooting
weight: 6
minutes: 7
namespaces: shop
---
# Q029 · NetworkPolicy: frontend can't reach backend

**Context:** `kubectl config use-context kind-cka`

Namespace `shop` has a default-deny ingress NetworkPolicy. Since it was added, pod `frontend` can't reach the `backend` Service.

Create a NetworkPolicy named `allow-frontend` so that:
- pods labelled `app=backend` accept traffic from pods labelled `app=frontend` on **TCP port 80**
- all other ingress to the backend pods stays blocked (pod `intruder` must still be refused)

Don't delete or modify the existing `default-deny` policy.
