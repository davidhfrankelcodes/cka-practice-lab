#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl taint node $W2 maintenance- || true
kubectl taint node $W2 maintenance=true:NoSchedule
reset_ns maint
apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: critical, namespace: maint}
spec:
  replicas: 1
  selector: {matchLabels: {app: critical}}
  template:
    metadata: {labels: {app: critical}}
    spec:
      nodeSelector: {kubernetes.io/hostname: cka-worker2}
      containers:
      - {name: app, image: "nginx:1.27"}
YAML
setup_done
