---
title: Secret as env vars and a volume
domain: Workloads & Scheduling
weight: 4
minutes: 5
namespaces: secrets
---
# Q079 · Secret as env vars and a volume

**Context:** `kubectl config use-context kind-cka`

In namespace `secrets`:

1. Create a Secret `db-creds` with keys `username` = `admin` and `password` = `S3cr3t-pa55`.
2. Create a pod `app` (image `busybox:1.37`, command `sleep infinity`) with
   - environment variables `DB_USER` and `DB_PASSWORD` from the Secret's `username` and `password` keys
   - the Secret mounted **read-only** at `/etc/creds`
