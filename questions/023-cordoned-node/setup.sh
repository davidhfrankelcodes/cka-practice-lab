#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl cordon $W2
reset_ns reports
kubectl -n reports create deployment reports --image=nginx:1.27
kubectl -n reports patch deploy reports -p '{"spec":{"template":{"spec":{"nodeSelector":{"kubernetes.io/hostname":"cka-worker2"}}}}}'
setup_done
