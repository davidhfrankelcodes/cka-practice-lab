#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n svc-port get svc shop             -> 8080/TCP, targetPort 8081
# kubectl -n svc-port get pod -l app=shop -o yaml | grep -i port   (httpd listens on 80)
kubectl -n svc-port patch svc shop --type=json -p '[{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
sleep 3
kubectl -n svc-port exec client -- wget -qO- -T 3 http://shop:8080
