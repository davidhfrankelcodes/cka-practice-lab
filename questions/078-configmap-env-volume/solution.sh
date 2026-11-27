#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n cfgmap create configmap web-config --from-literal=APP_MODE=staging --from-literal=index.html='Hello from staging'
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: web
  namespace: cfgmap
spec:
  containers:
  - name: web
    image: nginx:1.27
    env:
    - name: APP_MODE
      valueFrom:
        configMapKeyRef: {name: web-config, key: APP_MODE}
    volumeMounts:
    - name: page
      mountPath: /usr/share/nginx/html/index.html
      subPath: index.html          # subPath mounts one file instead of replacing the directory
  volumes:
  - name: page
    configMap: {name: web-config}
YAML
kubectl -n cfgmap wait --for=condition=Ready pod/web --timeout=120s
