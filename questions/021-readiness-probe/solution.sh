#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n ready describe pod -l app=catalog  -> "Readiness probe failed: dial tcp ...:8080: connect: connection refused"
kubectl -n ready patch deploy catalog --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/tcpSocket/port","value":80}]'
kubectl -n ready rollout status deploy catalog --timeout=120s
