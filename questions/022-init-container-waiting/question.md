---
title: Pod stuck in Init
domain: Troubleshooting
weight: 4
minutes: 5
namespaces: init
---
# Q022 · Pod stuck in Init

**Context:** `kubectl config use-context kind-cka`

Deployment `app` in namespace `init` is stuck with status `Init:0/1`. A Redis Deployment `db` is already running in the namespace.

Find out what the init container is waiting for and provide it: create a ClusterIP Service named `db` that exposes the `db` pods on port `6379`. Don't modify either Deployment.
