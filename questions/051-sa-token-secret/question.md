---
title: Long-lived ServiceAccount token
domain: Cluster Architecture
weight: 4
minutes: 5
namespaces: ci
---
# Q051 · Long-lived ServiceAccount token

**Context:** `kubectl config use-context kind-cka`

An external CI system needs a long-lived token for ServiceAccount `builder` in namespace `ci`.

1. Create a Secret `builder-token` in `ci` that holds a token for `builder` (the kind Kubernetes fills in for you).
2. Write the **decoded** token to `answers/051/token.txt`.
