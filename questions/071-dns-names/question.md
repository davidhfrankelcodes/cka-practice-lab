---
title: DNS names of Services and pods
domain: Services & Networking
weight: 3
minutes: 4
namespaces: dns-names
---
# Q071 · DNS names of Services and pods

**Context:** `kubectl config use-context kind-cka`

In namespace `dns-names` there's a Service `api` and a pod `worker`.

1. Write the fully qualified DNS name of Service `api` to `answers/071/svc.txt`.
2. Write the IP-based DNS name of pod `worker` (the `A` record Kubernetes DNS serves for pods) to `answers/071/pod.txt`.

Both names must resolve from inside the cluster.
