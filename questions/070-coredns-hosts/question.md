---
title: CoreDNS: custom host entry
domain: Services & Networking
weight: 6
minutes: 7
namespaces: dns-custom
exclusive: coredns
---
# Q070 · CoreDNS: custom host entry

**Context:** `kubectl config use-context kind-cka`

A legacy system must be reachable from all pods by the name `legacy.internal`, which should resolve to `10.10.10.10`.

Configure the cluster's CoreDNS to answer this. Normal cluster DNS must keep working. Test from pod `client` in namespace `dns-custom`.
