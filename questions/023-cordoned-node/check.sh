#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "cka-worker2 is schedulable" test -z "$(jp node $W2 '{.spec.unschedulable}')"
eq "reports is available" "$(jp deploy reports -n reports '{.status.availableReplicas}')" 1
eq "nodeSelector unchanged" "$(jp deploy reports -n reports '{.spec.template.spec.nodeSelector}')" '{"kubernetes.io/hostname":"cka-worker2"}'
result
