#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
node $W1 "systemctl disable --now kubelet"
wait_node $W1 Unknown || wait_node $W1 False
setup_done
