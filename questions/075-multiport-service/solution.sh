#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# Named targetPorts survive the container changing its port number (here the exporter listens on 9100).
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata:
  name: app
  namespace: multiport
spec:
  selector: {app: app}
  ports:
  - {name: http, port: 80, targetPort: http}
  - {name: metrics, port: 9113, targetPort: metrics}
YAML
kubectl -n multiport exec client -- wget -qO- -T 3 http://app:9113/metrics
