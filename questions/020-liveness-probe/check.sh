#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "liveness probe path is /" "$(jp deploy portal -n probes '{.spec.template.spec.containers[0].livenessProbe.httpGet.path}')" /
eq "liveness probe port is 80" "$(jp deploy portal -n probes '{.spec.template.spec.containers[0].livenessProbe.httpGet.port}')" 80
eq "2 replicas ready" "$(jp deploy portal -n probes '{.status.readyReplicas}')" 2
eq "deployment rolled out (no old pods)" "$(jp deploy portal -n probes '{.status.updatedReplicas}/{.status.replicas}')" 2/2
eq "current pods haven't restarted" "$(kubectl -n probes get pod -l app=portal -o jsonpath='{.items[*].status.containerStatuses[0].restartCount}' | tr ' ' '\n' | sort -u)" 0
result
