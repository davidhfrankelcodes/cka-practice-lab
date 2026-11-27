#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns canary
apply <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata: {name: cka-canary}
spec: {controllerName: example.com/cka-gateway-controller}
---
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: gw, namespace: canary}
spec:
  gatewayClassName: cka-canary
  listeners: [{name: http, protocol: HTTP, port: 80}]
YAML
for v in web-v1 web-v2; do kubectl -n canary create deployment $v --image=nginx:1.27; kubectl -n canary expose deploy $v --port=80; done
setup_done
