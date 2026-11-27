#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns shop
kubectl -n shop create deployment backend --image=nginx:1.27
kubectl -n shop expose deploy backend --port=80
kubectl -n shop run frontend -l app=frontend --image=busybox:1.37 --restart=Never -- sleep infinity
kubectl -n shop run intruder -l app=other --image=busybox:1.37 --restart=Never -- sleep infinity
apply <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: default-deny, namespace: shop}
spec:
  podSelector: {}
  policyTypes: [Ingress]
YAML
wait_ready pod/frontend pod/intruder -n shop
setup_done
