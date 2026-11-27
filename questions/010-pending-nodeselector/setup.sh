#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl label node $W2 disktype- 
reset_ns ssd
apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: db-cache, namespace: ssd}
spec:
  replicas: 2
  selector: {matchLabels: {app: db-cache}}
  template:
    metadata: {labels: {app: db-cache}}
    spec:
      nodeSelector: {disktype: ssd}
      containers:
      - {name: redis, image: "redis:7.4"}
YAML
setup_done
