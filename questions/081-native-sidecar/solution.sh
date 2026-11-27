#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: app
  namespace: sidecar
spec:
  initContainers:
  - name: log-shipper
    image: busybox:1.37
    restartPolicy: Always            # this is what makes an init container a native sidecar
    command: ["sh", "-c", "tail -F /var/log/nginx/access.log"]
    volumeMounts: [{name: logs, mountPath: /var/log/nginx}]
  containers:
  - name: web
    image: nginx:1.27
    volumeMounts: [{name: logs, mountPath: /var/log/nginx}]
  volumes:
  - name: logs
    emptyDir: {}
YAML
kubectl -n sidecar wait --for=condition=Ready pod/app --timeout=120s
