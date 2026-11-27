#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns stateful
apply <<'YAML'
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: db, namespace: stateful}
spec:
  serviceName: db
  replicas: 2
  selector: {matchLabels: {app: db}}
  template:
    metadata: {labels: {app: db}}
    spec:
      containers:
      - {name: redis, image: "redis:7.4", ports: [{containerPort: 6379}]}
YAML
client_pod stateful
setup_done
