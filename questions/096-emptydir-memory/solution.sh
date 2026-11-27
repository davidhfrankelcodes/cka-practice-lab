#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: pipeline
  namespace: shared
spec:
  containers:
  - name: producer
    image: busybox:1.37
    command: ["sh", "-c", "while true; do date >> /work/out.log; sleep 5; done"]
    volumeMounts: [{name: work, mountPath: /work}]
  - name: consumer
    image: busybox:1.37
    command: ["sh", "-c", "tail -F /work/out.log"]
    volumeMounts: [{name: work, mountPath: /work}]
  volumes:
  - name: work
    emptyDir:
      medium: Memory      # tmpfs; counts against the containers' memory limits
      sizeLimit: 64Mi
YAML
kubectl -n shared wait --for=condition=Ready pod/pipeline --timeout=120s
