#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# The trap: namespaceSelector and podSelector in the SAME "from" element = AND.
# As two separate list items ("- namespaceSelector" / "- podSelector") they'd be OR.
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-partner-gateways
  namespace: payments
spec:
  podSelector:
    matchLabels: {app: api}
  policyTypes: [Ingress]
  ingress:
  - from:
    - namespaceSelector:
        matchLabels: {access: payments}
      podSelector:
        matchLabels: {role: gateway}
    ports:
    - {protocol: TCP, port: 80}
YAML
