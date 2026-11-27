#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n probes get pods                    -> RESTARTS climbing
# kubectl -n probes describe pod -l app=portal  -> "Liveness probe failed: HTTP probe failed with statuscode: 404"
kubectl -n probes patch deploy portal --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/livenessProbe/httpGet/path","value":"/"}]'
kubectl -n probes rollout status deploy portal --timeout=120s
