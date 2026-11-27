---
title: CRDs: explore an installed operator
domain: Cluster Architecture
weight: 4
minutes: 4
namespaces: 
---
# Q047 · CRDs: explore an installed operator

**Context:** `kubectl config use-context kind-cka`

A certificate operator has been installed. Its CRDs belong to the API group `cert.example.io`.

1. Write the names of all CRDs in group `cert.example.io` to `answers/047/crds.txt`, one per line.
2. Save the documentation of the `spec.subject` field of the `Certificate` resource, as shown by kubectl, to `answers/047/subject.txt`.
