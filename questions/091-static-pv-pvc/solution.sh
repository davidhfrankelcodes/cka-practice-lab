#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolume
metadata:
  name: pv-logs
spec:
  capacity: {storage: 500Mi}
  accessModes: [ReadWriteOnce]
  persistentVolumeReclaimPolicy: Retain
  storageClassName: manual
  hostPath: {path: /mnt/logs}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: logs-claim
  namespace: storage-static
spec:
  storageClassName: manual          # must match the PV, or the default class would be used
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 500Mi}}
---
apiVersion: v1
kind: Pod
metadata:
  name: logger
  namespace: storage-static
spec:
  containers:
  - name: logger
    image: busybox:1.37
    command: ["sh", "-c", "date >> /var/log/app/start.log; sleep infinity"]
    volumeMounts: [{name: logs, mountPath: /var/log/app}]
  volumes:
  - name: logs
    persistentVolumeClaim: {claimName: logs-claim}
YAML
kubectl -n storage-static wait --for=condition=Ready pod/logger --timeout=120s
