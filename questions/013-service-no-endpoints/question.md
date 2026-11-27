---
title: Service has no endpoints
domain: Troubleshooting
weight: 5
minutes: 5
namespaces: svc-sel
---
# Q013 · Service has no endpoints

**Context:** `kubectl config use-context kind-cka`

In namespace `svc-sel`, requests to `http://webapp-svc` from pod `client` time out, even though the `webapp` Deployment's pods are running.

Fix the problem by changing the **Service only**. Don't touch the Deployment.
