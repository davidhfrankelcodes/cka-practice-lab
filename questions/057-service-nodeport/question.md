---
title: NodePort Service
domain: Services & Networking
weight: 4
minutes: 4
namespaces: nodeport
exclusive: nodeport-30080
---
# Q057 · NodePort Service

**Context:** `kubectl config use-context kind-cka`

Deployment `landing` in namespace `nodeport` serves a web page on port 80.

Expose it with a Service `landing` of type **NodePort** on node port **30080**. In this lab, node port 30080 is forwarded to your machine, so `curl http://localhost:30080` must return the page.
