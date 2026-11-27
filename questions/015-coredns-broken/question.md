---
title: Cluster DNS: names don't resolve
domain: Troubleshooting
weight: 7
minutes: 8
namespaces: dns-debug
exclusive: coredns
---
# Q015 · Cluster DNS: names don't resolve

**Context:** `kubectl config use-context kind-cka`

Pods can no longer resolve Service names. From pod `client` in namespace `dns-debug`, `nslookup kubernetes.default.svc.cluster.local` fails, yet the CoreDNS pods are running.

Find the misconfiguration and fix cluster DNS.
