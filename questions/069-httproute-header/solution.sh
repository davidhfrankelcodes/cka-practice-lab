#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: app
  namespace: headers
spec:
  parentRefs: [{name: gw}]
  rules:
  - matches:
    - headers:
      - {name: X-Env, value: beta}      # type Exact is the default
    backendRefs: [{name: beta, port: 80}]
  - backendRefs: [{name: stable, port: 80}]   # no matches = matches everything (PathPrefix /)
YAML
