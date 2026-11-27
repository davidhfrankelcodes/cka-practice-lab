---
title: Helm: clean up failed releases
domain: Cluster Architecture
weight: 4
minutes: 5
namespaces: helm-x helm-y
---
# Q043 · Helm: clean up failed releases

**Context:** `kubectl config use-context kind-cka`

Several Helm releases are installed across the cluster. Some of them failed.

1. Write the names of all releases that are in the **failed** state, in any namespace, to `answers/043/failed.txt` (one per line).
2. Uninstall those failed releases. Leave the healthy ones alone.
