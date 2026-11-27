#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns rollout-ops; rm -f "${ANS:?}/history.txt"
kubectl -n rollout-ops create deployment web --image=nginx:1.27 --replicas=2
setup_done
