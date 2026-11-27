#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
node $W2 "systemctl disable --now containerd"
wait_node $W2 False || wait_node $W2 Unknown
setup_done
