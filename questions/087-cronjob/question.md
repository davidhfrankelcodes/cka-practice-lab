---
title: CronJob
domain: Workloads & Scheduling
weight: 5
minutes: 6
namespaces: cron
---
# Q087 · CronJob

**Context:** `kubectl config use-context kind-cka`

In namespace `cron`:

1. Create a CronJob `cleanup` (image `busybox:1.37`, command `sh -c 'echo cleaning up'`) that runs **every 15 minutes**, never runs two jobs at the same time, keeps **2** successful and **1** failed job in its history.
2. Don't wait 15 minutes: trigger it once right now by creating a Job `cleanup-manual` **from the CronJob**, and let it complete.
