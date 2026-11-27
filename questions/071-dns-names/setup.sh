#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns dns-names; rm -f "${ANS:?}"/*.txt
kubectl -n dns-names create deployment api --image=nginx:1.27; kubectl -n dns-names expose deploy api --port=80
kubectl -n dns-names run worker --image=busybox:1.37 -- sleep infinity
wait_ready pod/worker -n dns-names
setup_done
