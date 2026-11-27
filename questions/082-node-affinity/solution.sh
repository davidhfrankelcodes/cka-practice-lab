#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl get nodes -L accelerator,zone
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gpu-job
  namespace: affinity
spec:
  replicas: 2
  selector: {matchLabels: {app: gpu-job}}
  template:
    metadata: {labels: {app: gpu-job}}
    spec:
      affinity:
        nodeAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            nodeSelectorTerms:
            - matchExpressions:
              - {key: accelerator, operator: In, values: [gpu-a, gpu-b]}
          preferredDuringSchedulingIgnoredDuringExecution:
          - weight: 50
            preference:
              matchExpressions:
              - {key: zone, operator: In, values: [east]}
      containers:
      - {name: nginx, image: "nginx:1.27"}
YAML
kubectl -n affinity rollout status deploy gpu-job --timeout=120s
