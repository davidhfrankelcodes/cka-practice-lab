---
title: NetworkPolicy: restrict egress
domain: Services & Networking
weight: 6
minutes: 7
namespaces: egress-lab
---
# Q061 · NetworkPolicy: restrict egress

**Context:** `kubectl config use-context kind-cka`

In namespace `egress-lab`, pods labelled `app=restricted` should only talk to the database.

Create a NetworkPolicy `restricted-egress` so that `app=restricted` pods may send traffic **only** to:
- pods labelled `app=db` on TCP port `80`
- DNS (UDP and TCP port `53`) anywhere, so names still resolve

Everything else they send must be blocked. Pod `restricted` must reach `http://db` but not `http://web`.
