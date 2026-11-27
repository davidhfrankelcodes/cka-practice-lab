#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns crash
kubectl -n crash create configmap app-config --from-literal=app.config='mode=production'
apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: backend, namespace: crash}
spec:
  replicas: 1
  selector: {matchLabels: {app: backend}}
  template:
    metadata: {labels: {app: backend}}
    spec:
      containers:
      - name: backend
        image: busybox:1.37
        command: ["sh", "-c", "cat /etc/app/app.conf && exec sleep 3600"]
        volumeMounts: [{name: config, mountPath: /etc/app}]
      volumes:
      - name: config
        configMap: {name: app-config}
YAML
setup_done
