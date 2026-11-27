#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
node $W1 "systemctl enable --now kubelet"
