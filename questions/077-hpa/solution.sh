#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl autoscale can't set behavior, so write YAML (start from: kubectl autoscale ... $do)
kubectl apply -f - <<'YAML'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: php
  namespace: hpa
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: php}
  minReplicas: 2
  maxReplicas: 6
  metrics:
  - type: Resource
    resource:
      name: cpu
      target: {type: Utilization, averageUtilization: 60}
  behavior:
    scaleDown:
      stabilizationWindowSeconds: 120
YAML
kubectl -n hpa get hpa php
