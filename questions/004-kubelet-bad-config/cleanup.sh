#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
restore_node_file $W1 /var/lib/kubelet/config.yaml
node $W1 "systemctl enable kubelet; systemctl restart kubelet"
