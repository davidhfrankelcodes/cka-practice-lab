#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-control-plane
#   grep -E 'cert-file|key-file|trusted-ca-file|listen-client' /etc/kubernetes/manifests/etcd.yaml
node $CP 'mkdir -p /opt/backup && ETCDCTL_API=3 etcdctl --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key \
  snapshot save /opt/backup/etcd-snapshot.db'
node $CP 'etcdutl snapshot status /opt/backup/etcd-snapshot.db -w table'
