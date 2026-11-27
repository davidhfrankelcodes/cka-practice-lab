---
title: Ingress with TLS
domain: Services & Networking
weight: 5
minutes: 6
namespaces: ing-tls
---
# Q065 · Ingress with TLS

**Context:** `kubectl config use-context kind-cka`

A certificate and key for `secure.example.com` are in `answers/065/tls.crt` and `answers/065/tls.key`.

In namespace `ing-tls`:
1. Create a TLS Secret `secure-tls` from those files.
2. Create an Ingress `secure` (class `nginx`) for host `secure.example.com` that sends all paths (`/`, prefix) to Service `web` on port 80 and terminates TLS for that host with `secure-tls`.
