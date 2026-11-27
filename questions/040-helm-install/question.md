---
title: Helm: install a chart with values
domain: Cluster Architecture
weight: 5
minutes: 5
namespaces: helm-web
---
# Q040 · Helm: install a chart with values

**Context:** `kubectl config use-context kind-cka`

A Helm chart for the company web server is in `answers/040/webchart`.

Install it as release `web` in namespace `helm-web` (create the namespace if needed), overriding the chart's defaults so that it runs **2 replicas** with image tag **`1.27`**.
