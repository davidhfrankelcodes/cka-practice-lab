#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata: {name: kv, namespace: sts-storage}
spec:
  clusterIP: None
  selector: {app: kv}
  ports: [{port: 6379}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: kv, namespace: sts-storage}
spec:
  serviceName: kv
  replicas: 2
  selector: {matchLabels: {app: kv}}
  template:
    metadata: {labels: {app: kv}}
    spec:
      containers:
      - name: redis
        image: redis:7.4
        volumeMounts: [{name: data, mountPath: /data}]
  volumeClaimTemplates:          # one PVC per pod: data-kv-0, data-kv-1
  - metadata: {name: data}
    spec:
      accessModes: [ReadWriteOnce]
      resources: {requests: {storage: 100Mi}}
YAML
kubectl -n sts-storage rollout status sts kv --timeout=240s
