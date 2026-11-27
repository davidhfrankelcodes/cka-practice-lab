---
title: CrashLoopBackOff: missing config file
domain: Troubleshooting
weight: 5
minutes: 6
namespaces: crash
---
# Q008 · CrashLoopBackOff: missing config file

**Context:** `kubectl config use-context kind-cka`

The Deployment `backend` in namespace `crash` is in `CrashLoopBackOff`.

Find out why and fix it. You may change the ConfigMap or how it's mounted, but **don't change the container's command**.
