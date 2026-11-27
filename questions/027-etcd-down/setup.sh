#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
F=/etc/kubernetes/manifests/etcd.yaml
backup_node_file $CP $F
node $CP "sed -i 's#--cert-file=/etc/kubernetes/pki/etcd/server.crt#--cert-file=/etc/kubernetes/pki/etcd/server.cert#' $F"
for _ in $(seq 60); do kubectl get --raw=/readyz >/dev/null 2>&1 || break; sleep 3; done
setup_done
