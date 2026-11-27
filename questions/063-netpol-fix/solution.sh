#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n orders get pods --show-labels         -> app=orders (policy selects app=order)
# kubectl -n orders get pod -l app=orders -o yaml  -> nginx listens on 80 (policy allows 8080)
# NetworkPolicy ports are the pod's port, not the Service port.
kubectl -n orders patch netpol allow-web --type=json -p '[
  {"op":"replace","path":"/spec/podSelector/matchLabels/app","value":"orders"},
  {"op":"replace","path":"/spec/ingress/0/ports/0/port","value":80}]'
