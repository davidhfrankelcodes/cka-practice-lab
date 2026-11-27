---
title: etcd restore from snapshot
domain: Cluster Architecture
weight: 10
minutes: 14
namespaces: restore-me
exclusive: control-plane
---
# Q037 · etcd restore from snapshot

**Context:** `kubectl config use-context kind-cka`

Someone deleted the namespace `restore-me` and everything in it. Fortunately, a snapshot was taken just before: `/opt/backup/etcd-pre-change.db` on `cka-control-plane`.

Restore the cluster from that snapshot:

1. Restore the snapshot into the data directory `/var/lib/etcd-restore` on `cka-control-plane`.
2. Reconfigure etcd to use the restored data.

Afterwards the namespace `restore-me` and its ConfigMap `marker` must exist again, and the cluster must be fully functional.

Reach the node with `ssh cka-control-plane`.
