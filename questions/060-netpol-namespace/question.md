---
title: NetworkPolicy: allow a namespace
domain: Services & Networking
weight: 5
minutes: 6
namespaces: metrics-app monitoring-sys other-team
---
# Q060 · NetworkPolicy: allow a namespace

**Context:** `kubectl config use-context kind-cka`

Pods labelled `app=exporter` in namespace `metrics-app` must only be scraped by the monitoring stack.

Create a NetworkPolicy `allow-monitoring` in `metrics-app` so that the `app=exporter` pods accept ingress **only** on TCP port `80` and **only** from namespaces labelled `team=monitoring`. Namespace `monitoring-sys` already carries that label; `other-team` doesn't and must be blocked.
