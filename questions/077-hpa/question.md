---
title: HorizontalPodAutoscaler
domain: Workloads & Scheduling
weight: 5
minutes: 5
namespaces: hpa
---
# Q077 · HorizontalPodAutoscaler

**Context:** `kubectl config use-context kind-cka`

Deployment `php` in namespace `hpa` must scale with load.

Create a HorizontalPodAutoscaler `php` (API version `autoscaling/v2`) for it that:
- keeps between **2** and **6** replicas
- targets **60%** average CPU utilisation
- waits **120 seconds** of stabilisation before scaling down
