#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "cka-worker tainted dedicated=ml:NoSchedule" "$(jp node $W1 '{.spec.taints[?(@.key=="dedicated")].value}:{.spec.taints[?(@.key=="dedicated")].effect}')" ml:NoSchedule
eq "trainer tolerates the taint" "$(jp deploy trainer -n dedicated '{.spec.template.spec.tolerations[?(@.key=="dedicated")].effect}')" NoSchedule
eq "trainer is available" "$(jp deploy trainer -n dedicated '{.status.availableReplicas}')" 1
eq "trainer runs on cka-worker" "$(kubectl -n dedicated get pod -l app=trainer --field-selector=status.phase=Running -o jsonpath='{.items[*].spec.nodeName}')" $W1
result
