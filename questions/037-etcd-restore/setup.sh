#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns restore-me
kubectl -n restore-me create configmap marker --from-literal=restored=yes
node $CP 'rm -rf /var/lib/etcd-restore; mkdir -p /opt/backup && etcdctl --endpoints=https://127.0.0.1:2379 --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key snapshot save /opt/backup/etcd-pre-change.db'
kubectl delete ns restore-me --wait --timeout=120s
setup_done
