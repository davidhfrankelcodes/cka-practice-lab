---
title: CreateContainerConfigError
domain: Troubleshooting
weight: 4
minutes: 4
namespaces: cfg
---
# Q019 · CreateContainerConfigError

**Context:** `kubectl config use-context kind-cka`

The Deployment `reporter` in namespace `cfg` isn't starting.

Find out what it needs and provide it: create the missing object with `MODE=production` and `LOG_LEVEL=info`. Don't modify the Deployment.
