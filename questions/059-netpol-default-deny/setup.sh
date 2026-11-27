#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns secure secure-client
kubectl -n secure create deployment vault --image=nginx:1.27; kubectl -n secure expose deploy vault --port=80
kubectl -n secure-client create deployment web --image=nginx:1.27; kubectl -n secure-client expose deploy web --port=80
client_pod secure-client; client_pod secure
wait_deploy secure vault; wait_deploy secure-client web
setup_done
