#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns svc-port; NS=svc-port
kubectl -n $NS create deployment shop --image=httpd:2.4
kubectl -n $NS create service clusterip shop --tcp=8080:8081
kubectl -n $NS run client --image=busybox:1.37 --restart=Never -- sleep infinity
wait_ready pod/client -n $NS
setup_done
