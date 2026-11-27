---
title: Service without a selector
domain: Services & Networking
weight: 6
minutes: 7
namespaces: legacy-ep
---
# Q073 · Service without a selector

**Context:** `kubectl config use-context kind-cka`

A legacy app runs outside of any Deployment: it's the pod `legacy-vm` in namespace `legacy-ep`, and it has no labels. Treat it as an external server whose IP you know. **Don't add labels to it.**

Create a Service `legacy-backend` on port 80 **without a selector**, and the matching endpoint object pointing at `legacy-vm`'s IP on port 80, so that pod `client` can reach `http://legacy-backend`.
