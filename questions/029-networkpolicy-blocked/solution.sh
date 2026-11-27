#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend
  namespace: shop
spec:
  podSelector:
    matchLabels: {app: backend}
  policyTypes: [Ingress]
  ingress:
  - from:
    - podSelector:
        matchLabels: {app: frontend}
    ports:
    - {protocol: TCP, port: 80}
YAML
kubectl -n shop exec frontend -- wget -qO- -T 3 http://backend | head -4
