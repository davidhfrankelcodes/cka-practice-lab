#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n cfg get pods     -> CreateContainerConfigError
# kubectl -n cfg describe pod -l app=reporter  -> configmap "app-settings" not found
kubectl -n cfg create configmap app-settings --from-literal=MODE=production --from-literal=LOG_LEVEL=info
# The kubelet retries on its own; restarting just makes it quicker:
kubectl -n cfg rollout restart deploy reporter
kubectl -n cfg rollout status deploy reporter --timeout=120s
