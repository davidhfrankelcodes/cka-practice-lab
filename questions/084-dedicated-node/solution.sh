#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl taint node cka-worker dedicated=ml:NoSchedule
# A toleration only *allows* the node; the nodeSelector makes the pods go there.
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: trainer
  namespace: dedicated
spec:
  replicas: 1
  selector: {matchLabels: {app: trainer}}
  template:
    metadata: {labels: {app: trainer}}
    spec:
      nodeSelector: {kubernetes.io/hostname: cka-worker}
      tolerations:
      - {key: dedicated, operator: Equal, value: ml, effect: NoSchedule}
      containers:
      - {name: trainer, image: "busybox:1.37", command: ["sleep", "infinity"]}
YAML
kubectl -n dedicated rollout status deploy trainer --timeout=120s
