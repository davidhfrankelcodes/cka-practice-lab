#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n team-a create quota team-a-quota --hard=pods=5,requests.cpu=1,requests.memory=1Gi,limits.cpu=2,limits.memory=2Gi
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: LimitRange
metadata:
  name: defaults
  namespace: team-a
spec:
  limits:
  - type: Container
    defaultRequest: {cpu: 100m, memory: 128Mi}
    default: {cpu: 200m, memory: 256Mi}
YAML
# Create the LimitRange before the pod: defaults are applied at admission time.
kubectl -n team-a run probe --image=nginx:1.27
kubectl -n team-a wait --for=condition=Ready pod/probe --timeout=120s
kubectl -n team-a get pod probe -o jsonpath='{.spec.containers[0].resources}'
