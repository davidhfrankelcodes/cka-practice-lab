---
title: Restarting pods: liveness probe
domain: Troubleshooting
weight: 5
minutes: 5
namespaces: probes
---
# Q020 · Restarting pods: liveness probe

**Context:** `kubectl config use-context kind-cka`

The pods of Deployment `portal` in namespace `probes` keep restarting.

Find out why. Fix the liveness probe so it checks path `/` on port `80`. The Deployment must keep a liveness probe, and the pods must stop restarting.
