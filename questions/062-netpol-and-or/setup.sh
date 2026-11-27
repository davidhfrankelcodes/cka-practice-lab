#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns payments partners partners-untrusted
kubectl label ns partners access=payments
kubectl -n payments create deployment api --image=nginx:1.27; kubectl -n payments expose deploy api --port=80
client_pod partners gateway role=gateway; client_pod partners other role=other; client_pod partners-untrusted gateway role=gateway
wait_deploy payments api
setup_done
