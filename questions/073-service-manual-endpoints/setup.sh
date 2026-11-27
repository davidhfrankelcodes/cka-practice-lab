#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns legacy-ep
kubectl -n legacy-ep run legacy-vm --image=nginx:1.27
kubectl -n legacy-ep label pod legacy-vm run-
client_pod legacy-ep
wait_ready pod/legacy-vm -n legacy-ep
setup_done
