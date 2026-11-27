#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: app
  namespace: projected
  labels: {tier: backend}
spec:
  containers:
  - name: app
    image: busybox:1.37
    command: ["sleep", "infinity"]
    volumeMounts: [{name: all-in-one, mountPath: /etc/app, readOnly: true}]
  volumes:
  - name: all-in-one
    projected:
      sources:
      - configMap: {name: app-cfg}
      - secret: {name: app-sec}
      - downwardAPI:
          items:
          - path: labels
            fieldRef: {fieldPath: metadata.labels}
YAML
kubectl -n projected wait --for=condition=Ready pod/app --timeout=120s
