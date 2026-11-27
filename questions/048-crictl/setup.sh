#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns cri; rm -f "${ANS:?}"/*.txt
kubectl -n cri run probe-target --image=nginx:1.27 --overrides='{"spec":{"nodeName":"cka-worker","containers":[{"name":"app","image":"nginx:1.27"}]}}'
wait_ready pod/probe-target -n cri
setup_done
