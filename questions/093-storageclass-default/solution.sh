#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: local-retain
  annotations:
    storageclass.kubernetes.io/is-default-class: "true"
provisioner: rancher.io/local-path
reclaimPolicy: Retain
volumeBindingMode: WaitForFirstConsumer
YAML
# Remove the default flag from the old default:
kubectl annotate sc standard storageclass.kubernetes.io/is-default-class=false --overwrite
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: proof, namespace: sc-test}
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 100Mi}}
---
apiVersion: v1
kind: Pod
metadata: {name: proof, namespace: sc-test}
spec:
  containers:
  - {name: proof, image: "busybox:1.37", command: ["sleep", "infinity"], volumeMounts: [{name: v, mountPath: /data}]}
  volumes:
  - {name: v, persistentVolumeClaim: {claimName: proof}}
YAML
kubectl -n sc-test wait --for=condition=Ready pod/proof --timeout=180s
