#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns lb
kubectl -n lb create deployment public --image=nginx:1.27
kubectl -n lb expose deploy public --type=LoadBalancer --port=80
client_pod lb
setup_done
