#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "cka-worker2 is labelled disktype=ssd" "$(jp node $W2 '{.metadata.labels.disktype}')" ssd
eq "Deployment nodeSelector unchanged" "$(jp deploy db-cache -n ssd '{.spec.template.spec.nodeSelector}')" '{"disktype":"ssd"}'
eq "2 replicas ready" "$(jp deploy db-cache -n ssd '{.status.readyReplicas}')" 2
eq "all pods on cka-worker2" "$(kubectl -n ssd get pod -l app=db-cache -o jsonpath='{.items[*].spec.nodeName}' | tr ' ' '\n' | sort -u)" $W2
result
