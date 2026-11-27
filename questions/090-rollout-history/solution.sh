#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n rollout-ops set image deploy/web nginx=nginx:1.28
# The CHANGE-CAUSE column comes from this annotation on the Deployment (copied to the new ReplicaSet):
kubectl -n rollout-ops annotate deploy web kubernetes.io/change-cause="upgrade to 1.28"
kubectl -n rollout-ops rollout status deploy web --timeout=120s
kubectl -n rollout-ops scale deploy web --replicas=5
kubectl -n rollout-ops rollout status deploy web --timeout=120s
kubectl -n rollout-ops rollout history deploy web > "$ANS/history.txt"
cat "$ANS/history.txt"
