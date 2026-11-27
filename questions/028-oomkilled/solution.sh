#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n oom describe pod -l app=cache   -> Last State: Terminated, Reason: OOMKilled, Exit Code: 137
kubectl -n oom set resources deploy cache -c cache --requests=memory=64Mi --limits=memory=128Mi
kubectl -n oom rollout status deploy cache --timeout=120s
