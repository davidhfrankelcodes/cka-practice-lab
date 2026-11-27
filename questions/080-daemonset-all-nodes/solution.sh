#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# Generate a Deployment and turn it into a DaemonSet (no "kubectl create daemonset"):
kubectl -n ds create deployment node-agent --image=busybox:1.37 --dry-run=client -o yaml -- sleep infinity > "$ANS/ds.yaml"
sed -i -e 's/^kind: Deployment/kind: DaemonSet/' -e '/^  replicas:/d' -e '/^  strategy:/d' "$ANS/ds.yaml"
# Tolerate the control-plane taint:
sed -i 's/^    spec:$/    spec:\n      tolerations:\n      - key: node-role.kubernetes.io\/control-plane\n        operator: Exists\n        effect: NoSchedule/' "$ANS/ds.yaml"
kubectl apply -f "$ANS/ds.yaml"
kubectl -n ds rollout status ds node-agent --timeout=120s
