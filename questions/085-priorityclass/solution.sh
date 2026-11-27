#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl create priorityclass critical-batch --value=100000 --description="critical batch jobs"
kubectl -n prio create deployment batch --image=busybox:1.37 -- sleep infinity
kubectl -n prio patch deploy batch -p '{"spec":{"template":{"spec":{"priorityClassName":"critical-batch"}}}}'
kubectl -n prio rollout status deploy batch --timeout=120s
