#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl taint node $W1 dedicated- || true
reset_ns dedicated
setup_done
