#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: restricted-egress
  namespace: egress-lab
spec:
  podSelector:
    matchLabels: {app: restricted}
  policyTypes: [Egress]
  egress:
  - to:
    - podSelector:
        matchLabels: {app: db}
    ports:
    - {protocol: TCP, port: 80}
  - ports:                         # no "to" = any destination, DNS ports only
    - {protocol: UDP, port: 53}
    - {protocol: TCP, port: 53}
YAML
