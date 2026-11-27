#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n secrets create secret generic db-creds --from-literal=username=admin --from-literal=password=S3cr3t-pa55
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: app
  namespace: secrets
spec:
  containers:
  - name: app
    image: busybox:1.37
    command: ["sleep", "infinity"]
    env:
    - name: DB_USER
      valueFrom: {secretKeyRef: {name: db-creds, key: username}}
    - name: DB_PASSWORD
      valueFrom: {secretKeyRef: {name: db-creds, key: password}}
    volumeMounts:
    - {name: creds, mountPath: /etc/creds, readOnly: true}
  volumes:
  - name: creds
    secret: {secretName: db-creds}
YAML
kubectl -n secrets wait --for=condition=Ready pod/app --timeout=120s
