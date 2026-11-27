#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns svc-sel; NS=svc-sel
kubectl -n $NS create deployment webapp --image=nginx:1.27 --replicas=2
kubectl -n $NS create service clusterip webapp-svc --tcp=80:80
kubectl -n $NS patch svc webapp-svc -p '{"spec":{"selector":{"app":"web-app"}}}'
kubectl -n $NS run client --image=busybox:1.37 --restart=Never -- sleep infinity
wait_ready pod/client -n $NS
setup_done
