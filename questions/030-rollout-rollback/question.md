---
title: Failed rollout: roll back
domain: Troubleshooting
weight: 4
minutes: 4
namespaces: rollout
---
# Q030 · Failed rollout: roll back

**Context:** `kubectl config use-context kind-cka`

An update to Deployment `checkout` in namespace `rollout` went wrong, and the rollout is stuck.

Roll `checkout` back to its **previous working revision**. Don't delete or recreate the Deployment.
