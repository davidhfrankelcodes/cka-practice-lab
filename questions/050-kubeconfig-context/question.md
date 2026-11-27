---
title: kubeconfig: add a context
domain: Cluster Architecture
weight: 3
minutes: 3
namespaces: 
---
# Q050 · kubeconfig: add a context

**Context:** `kubectl config use-context kind-cka`

In **your default kubeconfig**:

1. Add a context named `ops-admin` that uses the existing cluster and user of context `kind-cka`, with default namespace `ops-tools`.
2. Write the names of all contexts in the kubeconfig to `answers/050/contexts.txt`, one per line.

Don't change the current context.
