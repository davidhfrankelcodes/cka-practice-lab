#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns capacity
apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: analytics, namespace: capacity}
spec:
  replicas: 2
  selector: {matchLabels: {app: analytics}}
  template:
    metadata: {labels: {app: analytics}}
    spec:
      containers:
      - name: worker
        image: busybox:1.37
        command: ["sleep", "infinity"]
        resources:
          requests: {cpu: "48", memory: 64Mi}
YAML
setup_done
