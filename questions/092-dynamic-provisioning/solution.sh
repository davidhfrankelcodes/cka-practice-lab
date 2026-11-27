#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl get storageclass          # "standard (default)"; omitting storageClassName uses it
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: cache-data
  namespace: dyn
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 300Mi}}
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cache
  namespace: dyn
spec:
  replicas: 1
  selector: {matchLabels: {app: cache}}
  template:
    metadata: {labels: {app: cache}}
    spec:
      containers:
      - name: redis
        image: redis:7.4
        volumeMounts: [{name: data, mountPath: /data}]
      volumes:
      - name: data
        persistentVolumeClaim: {claimName: cache-data}
YAML
# The PVC stays Pending until the pod is scheduled (volumeBindingMode: WaitForFirstConsumer).
kubectl -n dyn rollout status deploy cache --timeout=180s
