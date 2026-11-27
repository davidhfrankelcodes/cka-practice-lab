---
title: etcd snapshot backup
domain: Cluster Architecture
weight: 7
minutes: 8
namespaces: 
---
# Q036 · etcd snapshot backup

**Context:** `kubectl config use-context kind-cka`

Take a snapshot backup of the cluster's etcd.

Save it on `cka-control-plane` as `/opt/backup/etcd-snapshot.db`. etcd serves on `https://127.0.0.1:2379`; you'll find the certificates you need in etcd's static pod manifest.

Reach the node with `ssh cka-control-plane`.
