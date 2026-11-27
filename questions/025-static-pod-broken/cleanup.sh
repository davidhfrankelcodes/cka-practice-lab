#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
node $W1 "rm -f /etc/kubernetes/manifests/static-web.yaml"
