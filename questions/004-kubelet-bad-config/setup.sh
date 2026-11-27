#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
F=/var/lib/kubelet/config.yaml
backup_node_file $W1 $F
node $W1 "sed -i 's#clientCAFile: /etc/kubernetes/pki/ca.crt#clientCAFile: /etc/kubernetes/pki/ca-cert.pem#' $F && systemctl restart kubelet"
wait_node $W1 Unknown || wait_node $W1 False
setup_done
