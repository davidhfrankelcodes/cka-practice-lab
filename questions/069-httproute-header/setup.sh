#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns headers
apply <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata: {name: cka-headers}
spec: {controllerName: example.com/cka-gateway-controller}
---
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: gw, namespace: headers}
spec:
  gatewayClassName: cka-headers
  listeners: [{name: http, protocol: HTTP, port: 80}]
YAML
for v in stable beta; do kubectl -n headers create deployment $v --image=nginx:1.27; kubectl -n headers expose deploy $v --port=80; done
setup_done
