#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns multiport
apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: app, namespace: multiport}
spec:
  replicas: 1
  selector: {matchLabels: {app: app}}
  template:
    metadata: {labels: {app: app}}
    spec:
      containers:
      - name: web
        image: nginx:1.27
        ports: [{name: http, containerPort: 80}]
      - name: exporter
        image: busybox:1.37
        command: ["sh","-c","mkdir -p /www && echo 'requests_total 42' > /www/metrics && exec httpd -f -p 9100 -h /www"]
        ports: [{name: metrics, containerPort: 9100}]
YAML
client_pod multiport
wait_deploy multiport app
setup_done
