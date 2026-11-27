#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n ssd describe pod -l app=db-cache  -> "3 node(s) didn't match Pod's node affinity/selector"
# kubectl get deploy -n ssd db-cache -o jsonpath='{.spec.template.spec.nodeSelector}'   -> disktype=ssd
kubectl label node cka-worker2 disktype=ssd
kubectl -n ssd rollout status deploy/db-cache --timeout=120s
