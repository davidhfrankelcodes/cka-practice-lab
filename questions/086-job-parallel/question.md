---
title: Job with completions and parallelism
domain: Workloads & Scheduling
weight: 4
minutes: 5
namespaces: jobs
---
# Q086 · Job with completions and parallelism

**Context:** `kubectl config use-context kind-cka`

Create a Job `render` in namespace `jobs` (image `busybox:1.37`) that runs `sh -c 'echo rendering frame; sleep 5'` and:

- needs **4** successful completions
- runs at most **2** pods at a time
- gives up after **3** failed retries
- is terminated if it runs longer than **120 seconds**

Let it complete.
