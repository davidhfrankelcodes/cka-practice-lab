---
title: ExternalName Service
domain: Services & Networking
weight: 2
minutes: 2
namespaces: ext
---
# Q072 · ExternalName Service

**Context:** `kubectl config use-context kind-cka`

Applications in namespace `ext` should reach the partner database through the in-cluster name `external-db`.

Create a Service `external-db` in `ext` that resolves to `db.partner.example.com`.
