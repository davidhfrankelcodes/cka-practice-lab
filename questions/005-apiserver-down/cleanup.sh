#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
restore_node_file $CP /etc/kubernetes/manifests/kube-apiserver.yaml
api_up 60
