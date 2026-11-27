#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns gw
apply <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata: {name: cka-gateway}
spec: {controllerName: example.com/cka-gateway-controller}
YAML
kubectl -n gw create deployment web --image=nginx:1.27; kubectl -n gw expose deploy web --port=80
setup_done
