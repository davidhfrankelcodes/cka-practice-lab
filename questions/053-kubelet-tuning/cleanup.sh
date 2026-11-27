#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
restore_node_file $W2 /var/lib/kubelet/config.yaml
node $W2 "systemctl restart kubelet"
