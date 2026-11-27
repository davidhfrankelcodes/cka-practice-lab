#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n migrate get ingress legacy -o yaml       # note host, paths, backends
kubectl -n migrate get gateway main-gw -o yaml      # listener name: https
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: app-route
  namespace: migrate
spec:
  parentRefs:
  - name: main-gw
    sectionName: https
  hostnames: [app.example.com]
  rules:
  - matches:
    - path: {type: PathPrefix, value: /api}
    backendRefs:
    - {name: api, port: 8080}
  - matches:
    - path: {type: PathPrefix, value: /}
    backendRefs:
    - {name: frontend, port: 80}
YAML
# TLS moves to the Gateway listener (already configured), so the route needs no TLS settings.
kubectl -n migrate delete ingress legacy
