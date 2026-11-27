#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns cfg
apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: reporter, namespace: cfg}
spec:
  replicas: 1
  selector: {matchLabels: {app: reporter}}
  template:
    metadata: {labels: {app: reporter}}
    spec:
      containers:
      - name: reporter
        image: busybox:1.37
        command: ["sh","-c","echo mode=$MODE level=$LOG_LEVEL; exec sleep infinity"]
        envFrom:
        - configMapRef: {name: app-settings}
YAML
setup_done
