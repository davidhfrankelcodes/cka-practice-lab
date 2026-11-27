#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n maint describe pod -l app=critical  -> "1 node(s) had untolerated taint {maintenance: true}"
# kubectl describe node cka-worker2 | grep Taints
kubectl -n maint patch deploy critical --type=json -p '[{"op":"add","path":"/spec/template/spec/tolerations","value":[
  {"key":"maintenance","operator":"Equal","value":"true","effect":"NoSchedule"}]}]'
kubectl -n maint rollout status deploy/critical --timeout=120s
