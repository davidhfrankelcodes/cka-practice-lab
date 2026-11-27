#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Secret
metadata:
  name: builder-token
  namespace: ci
  annotations:
    kubernetes.io/service-account.name: builder
type: kubernetes.io/service-account-token
YAML
# the token controller fills in .data.token a moment later
until [ -n "$(kubectl -n ci get secret builder-token -o jsonpath='{.data.token}')" ]; do sleep 2; done
kubectl -n ci get secret builder-token -o jsonpath='{.data.token}' | base64 -d > "$ANS/token.txt"
# (For short-lived tokens you'd use: kubectl -n ci create token builder)
