#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete pod q1-pod --ignore-not-found --wait=false
restore_node_file $W2 /etc/systemd/system/kubelet.service.d/10-kubeadm.conf
node $W2 "systemctl daemon-reload; systemctl enable kubelet; systemctl restart kubelet"
