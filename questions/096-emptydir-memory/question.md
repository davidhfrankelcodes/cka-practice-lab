---
title: Share data between containers
domain: Storage
weight: 4
minutes: 5
namespaces: shared
---
# Q096 · Share data between containers

**Context:** `kubectl config use-context kind-cka`

Create a pod `pipeline` in namespace `shared` with two containers sharing a scratch volume `work`:

- `producer` (image `busybox:1.37`): `sh -c 'while true; do date >> /work/out.log; sleep 5; done'`
- `consumer` (image `busybox:1.37`): `sh -c 'tail -F /work/out.log'`

The volume must be **RAM-backed**, limited to **64Mi**, and mounted at `/work` in both containers.
