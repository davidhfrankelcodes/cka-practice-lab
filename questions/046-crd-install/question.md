---
title: CRD: install and create a custom resource
domain: Cluster Architecture
weight: 4
minutes: 5
namespaces: crd-demo
---
# Q046 · CRD: install and create a custom resource

**Context:** `kubectl config use-context kind-cka`

The backup operator ships a CustomResourceDefinition in `answers/046/backup-crd.yaml`.

1. Install the CRD.
2. Create a `Backup` named `nightly` in namespace `crd-demo` with `schedule` set to `0 2 * * *` and `retentionDays` set to `7`.
