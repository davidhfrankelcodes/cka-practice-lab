#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns oom
apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: cache, namespace: oom}
spec:
  replicas: 1
  selector: {matchLabels: {app: cache}}
  template:
    metadata: {labels: {app: cache}}
    spec:
      containers:
      - name: cache
        image: busybox:1.37
        command: ["sh","-c","echo warming cache; head -c 50000000 /dev/zero | tail -c 50000000 > /dev/null; echo warm; exec sleep infinity"]
        resources:
          requests: {memory: 16Mi}
          limits: {memory: 32Mi}
YAML
setup_done
