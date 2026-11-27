---
title: Headless Service for a StatefulSet
domain: Services & Networking
weight: 5
minutes: 5
namespaces: stateful
---
# Q058 · Headless Service for a StatefulSet

**Context:** `kubectl config use-context kind-cka`

StatefulSet `db` in namespace `stateful` expects a governing Service, but it doesn't exist, so its pods have no stable DNS names.

Create the Service it needs so that `db-0.db.stateful.svc.cluster.local` resolves to the pod `db-0`. The Service must expose port `6379`.
