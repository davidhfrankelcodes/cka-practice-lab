#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
A='{.spec.template.spec.affinity.nodeAffinity'
req=$(jp deploy gpu-job -n affinity "$A.requiredDuringSchedulingIgnoredDuringExecution.nodeSelectorTerms[0].matchExpressions[0]}")
ok "required: accelerator In [gpu-a gpu-b]" bash -c "grep -q '\"key\":\"accelerator\"' <<<'$req' && grep -q '\"operator\":\"In\"' <<<'$req' && grep -q 'gpu-a' <<<'$req' && grep -q 'gpu-b' <<<'$req'"
eq "preferred: zone=east weight 50" "$(jp deploy gpu-job -n affinity "$A.preferredDuringSchedulingIgnoredDuringExecution[0].weight}:$A.preferredDuringSchedulingIgnoredDuringExecution[0].preference.matchExpressions[0].key}=$A.preferredDuringSchedulingIgnoredDuringExecution[0].preference.matchExpressions[0].values[0]}")" 50:zone=east
eq "2 replicas available" "$(jp deploy gpu-job -n affinity '{.status.availableReplicas}')" 2
eq "pods only on cka-worker (the only gpu node)" "$(kubectl -n affinity get pod -l app=gpu-job -o jsonpath='{.items[*].spec.nodeName}' | tr ' ' '\n' | sort -u)" $W1
result
