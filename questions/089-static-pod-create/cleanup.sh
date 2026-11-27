#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
node $W2 "rm -f /etc/kubernetes/manifests/node-exporter.yaml"
