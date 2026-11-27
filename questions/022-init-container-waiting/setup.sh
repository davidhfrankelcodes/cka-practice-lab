#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns init
kubectl -n init create deployment db --image=redis:7.4
apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: app, namespace: init}
spec:
  replicas: 1
  selector: {matchLabels: {app: app}}
  template:
    metadata: {labels: {app: app}}
    spec:
      initContainers:
      - name: wait-for-db
        image: busybox:1.37
        command: ["sh","-c","until nslookup db.init.svc.cluster.local; do echo waiting for db; sleep 2; done"]
      containers:
      - {name: app, image: "nginx:1.27"}
YAML
setup_done
