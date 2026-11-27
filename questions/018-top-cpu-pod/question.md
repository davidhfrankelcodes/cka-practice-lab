---
title: Find the pod using the most CPU
domain: Troubleshooting
weight: 4
minutes: 4
namespaces: metrics
---
# Q018 · Find the pod using the most CPU

**Context:** `kubectl config use-context kind-cka`

Several pods labelled `app=batch` run in namespace `metrics`. One of them is using far more CPU than the others.

Write the **name** of the `app=batch` pod with the highest CPU usage to `answers/018/top-pod.txt`.

Metrics can take a minute to appear after the pods start.
