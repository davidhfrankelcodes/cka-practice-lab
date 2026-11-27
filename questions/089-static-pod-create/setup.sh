#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
node $W2 "rm -f /etc/kubernetes/manifests/node-exporter.yaml"
setup_done
