#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "memory request 64Mi" "$(jp deploy cache -n oom '{.spec.template.spec.containers[0].resources.requests.memory}')" 64Mi
eq "memory limit 128Mi" "$(jp deploy cache -n oom '{.spec.template.spec.containers[0].resources.limits.memory}')" 128Mi
eq "cache is available" "$(jp deploy cache -n oom '{.status.availableReplicas}')" 1
ok "cache finished warming (logged 'warm')" bash -c "kubectl -n oom logs deploy/cache | grep -qx warm"
result
