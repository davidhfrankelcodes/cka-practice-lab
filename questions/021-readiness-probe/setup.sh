#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns ready
apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: catalog, namespace: ready}
spec:
  replicas: 2
  selector: {matchLabels: {app: catalog}}
  template:
    metadata: {labels: {app: catalog}}
    spec:
      containers:
      - name: web
        image: nginx:1.27
        ports: [{containerPort: 80}]
        readinessProbe:
          tcpSocket: {port: 8080}
          periodSeconds: 5
YAML
kubectl -n ready create service clusterip catalog --tcp=80:80
setup_done
