#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns access
kubectl delete pv shared-pv --ignore-not-found --wait
apply <<'YAML'
apiVersion: v1
kind: PersistentVolume
metadata: {name: shared-pv}
spec:
  capacity: {storage: 1Gi}
  accessModes: [ReadWriteOnce]
  storageClassName: manual
  hostPath: {path: /mnt/shared}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: shared-claim, namespace: access}
spec:
  storageClassName: manual
  accessModes: [ReadWriteMany]
  resources: {requests: {storage: 1Gi}}
---
apiVersion: v1
kind: Pod
metadata: {name: reader, namespace: access}
spec:
  containers:
  - {name: reader, image: "busybox:1.37", command: ["sleep", "infinity"], volumeMounts: [{name: v, mountPath: /data}]}
  volumes:
  - {name: v, persistentVolumeClaim: {claimName: shared-claim}}
YAML
setup_done
