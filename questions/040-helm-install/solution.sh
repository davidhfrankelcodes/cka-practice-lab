#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# Find the value names first:
helm show values "$ANS/webchart" | grep -nE 'replicaCount|tag:'
helm install web "$ANS/webchart" -n helm-web --create-namespace --set replicaCount=2 --set image.tag=1.27
kubectl -n helm-web rollout status deploy web-webchart --timeout=180s
