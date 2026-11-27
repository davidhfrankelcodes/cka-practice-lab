#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
F=/etc/systemd/system/kubelet.service.d/10-kubeadm.conf
kubectl delete pod q1-pod --ignore-not-found
backup_node_file $W2 $F
node $W2 "sed -i 's#^ExecStart=/usr/bin/kubelet #ExecStart=/usr/local/bin/kubelet #' $F && systemctl daemon-reload && systemctl restart kubelet"
for _ in $(seq 60); do [[ $(jp node $W2 '{.status.conditions[?(@.type=="Ready")].status}') != True ]] && break; sleep 2; done
setup_done
