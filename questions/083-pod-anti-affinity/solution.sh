#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cache
  namespace: spread
spec:
  replicas: 2
  selector: {matchLabels: {app: cache}}
  template:
    metadata: {labels: {app: cache}}
    spec:
      affinity:
        podAntiAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
          - labelSelector:
              matchLabels: {app: cache}
            topologyKey: kubernetes.io/hostname
      containers:
      - {name: redis, image: "redis:7.4"}
YAML
kubectl -n spread rollout status deploy cache --timeout=120s
kubectl -n spread scale deploy cache --replicas=3
# The 3rd pod stays Pending: only 2 schedulable workers (the control plane is tainted).
sleep 10; kubectl -n spread get pods -o wide
