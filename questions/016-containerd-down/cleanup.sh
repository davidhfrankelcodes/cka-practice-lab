#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
node $W2 "systemctl enable --now containerd"
