#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n deploy-strat create deployment api --image=nginx:1.27 --replicas=4 --dry-run=client -o yaml > "$ANS/api.yaml"
# Add under spec:   strategy: {type: RollingUpdate, rollingUpdate: {maxSurge: 1, maxUnavailable: 0}}
sed -i 's/^  strategy: {}$/  strategy:\n    type: RollingUpdate\n    rollingUpdate:\n      maxSurge: 1\n      maxUnavailable: 0/' "$ANS/api.yaml"
kubectl apply -f "$ANS/api.yaml"
kubectl -n deploy-strat rollout status deploy api --timeout=180s
kubectl -n deploy-strat set image deploy/api nginx=nginx:1.28
kubectl -n deploy-strat rollout status deploy api --timeout=180s
