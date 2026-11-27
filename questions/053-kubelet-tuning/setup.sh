#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
backup_node_file $W2 /var/lib/kubelet/config.yaml
setup_done
