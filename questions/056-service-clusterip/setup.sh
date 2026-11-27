#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns net-expose
kubectl -n net-expose create deployment api --image=httpd:2.4
client_pod net-expose
setup_done
