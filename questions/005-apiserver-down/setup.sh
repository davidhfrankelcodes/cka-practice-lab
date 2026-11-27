#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
F=/etc/kubernetes/manifests/kube-apiserver.yaml
backup_node_file $CP $F
node $CP "sed -i 's#--etcd-servers=https://127.0.0.1:2379#--etcd-servers=https://127.0.0.1:2399#' $F"
for _ in $(seq 60); do kubectl get --raw=/readyz >/dev/null 2>&1 || break; sleep 3; done
setup_done
