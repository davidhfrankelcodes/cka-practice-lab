#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns local-pv
kubectl delete pv fast-local --ignore-not-found --wait
kubectl delete sc local-storage --ignore-not-found
node $W2 "mkdir -p /mnt/fast-disk"
setup_done
