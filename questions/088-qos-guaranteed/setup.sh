#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns qos
kubectl -n qos create deployment ledger --image=nginx:1.27 --replicas=2
setup_done
