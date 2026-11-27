#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
node $W1 "cat > /etc/kubernetes/manifests/static-web.yaml" <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: static-web
  labels: {app: static-web}
spec:
  contianers:
  - name: web
    image: nginx:1.27
    ports:
    - containerPort: 80
YAML
setup_done
