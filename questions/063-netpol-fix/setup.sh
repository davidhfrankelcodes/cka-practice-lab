#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns orders
kubectl -n orders create deployment orders --image=nginx:1.27; kubectl -n orders expose deploy orders --port=80
client_pod orders web app=web; client_pod orders scanner app=scanner
apply <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: default-deny, namespace: orders}
spec: {podSelector: {}, policyTypes: [Ingress]}
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: allow-web, namespace: orders}
spec:
  podSelector:
    matchLabels: {app: order}
  policyTypes: [Ingress]
  ingress:
  - from:
    - podSelector:
        matchLabels: {app: web}
    ports:
    - {protocol: TCP, port: 8080}
YAML
wait_deploy orders orders
setup_done
