#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "taint maintenance=true:NoSchedule still on cka-worker2" "$(jp node $W2 '{.spec.taints[?(@.key=="maintenance")].value}:{.spec.taints[?(@.key=="maintenance")].effect}')" true:NoSchedule
eq "nodeSelector unchanged" "$(jp deploy critical -n maint '{.spec.template.spec.nodeSelector}')" '{"kubernetes.io/hostname":"cka-worker2"}'
eq "deployment critical is available" "$(jp deploy critical -n maint '{.status.availableReplicas}')" 1
eq "pod runs on cka-worker2" "$(kubectl -n maint get pod -l app=critical --field-selector=status.phase=Running -o jsonpath='{.items[0].spec.nodeName}')" $W2
result
