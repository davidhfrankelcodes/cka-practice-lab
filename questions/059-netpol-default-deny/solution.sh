#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: deny-all-ingress
  namespace: secure
spec:
  podSelector: {}          # every pod in the namespace
  policyTypes: [Ingress]   # no ingress rules listed = nothing allowed in; egress unaffected
YAML
