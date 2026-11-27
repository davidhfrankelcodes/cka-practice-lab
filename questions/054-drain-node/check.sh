#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "cka-worker2 is unschedulable" "$(jp node $W2 '{.spec.unschedulable}')" true
left=$(kubectl get pods -A --field-selector spec.nodeName=$W2 -o jsonpath='{range .items[*]}{.metadata.ownerReferences[0].kind}{"\n"}{end}' | grep -v -E '^(DaemonSet|Node)$' | grep -c . || true)
eq "only DaemonSet/static pods left on cka-worker2" "$left" 0
eq "web has 3 available replicas" "$(jp deploy web -n drain '{.status.availableReplicas}')" 3
result
