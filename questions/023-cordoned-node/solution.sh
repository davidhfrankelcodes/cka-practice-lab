#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl get nodes   -> cka-worker2  Ready,SchedulingDisabled
kubectl uncordon cka-worker2
kubectl -n reports rollout status deploy reports --timeout=120s
