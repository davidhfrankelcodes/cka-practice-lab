#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "PriorityClass value" "$(jp priorityclass critical-batch '{.value}')" 100000
ok "not global default" test "$(jp priorityclass critical-batch '{.globalDefault}')" != true
eq "batch uses critical-batch" "$(jp deploy batch -n prio '{.spec.template.spec.priorityClassName}')" critical-batch
eq "batch pod got priority 100000" "$(kubectl -n prio get pod -l app=batch -o jsonpath='{.items[0].spec.priority}')" 100000
result
