#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns migrate
apply <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata: {name: cka-migrate}
spec: {controllerName: example.com/cka-gateway-controller}
YAML
for s in frontend:80 api:8080; do n=${s%%:*}; p=${s##*:}; kubectl -n migrate create deployment $n --image=nginx:1.27; kubectl -n migrate expose deploy $n --port=$p --target-port=80; done
openssl req -x509 -nodes -newkey rsa:2048 -days 30 -subj "/CN=app.example.com" -keyout /tmp/cka067.key -out /tmp/cka067.crt
kubectl -n migrate create secret tls app-tls --cert=/tmp/cka067.crt --key=/tmp/cka067.key; rm -f /tmp/cka067.key /tmp/cka067.crt
apply <<'YAML'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: legacy, namespace: migrate}
spec:
  ingressClassName: nginx
  tls: [{hosts: [app.example.com], secretName: app-tls}]
  rules:
  - host: app.example.com
    http:
      paths:
      - {path: /api, pathType: Prefix, backend: {service: {name: api, port: {number: 8080}}}}
      - {path: /, pathType: Prefix, backend: {service: {name: frontend, port: {number: 80}}}}
---
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: main-gw, namespace: migrate}
spec:
  gatewayClassName: cka-migrate
  listeners:
  - name: https
    protocol: HTTPS
    port: 443
    hostname: app.example.com
    tls:
      mode: Terminate
      certificateRefs: [{name: app-tls}]
YAML
setup_done
