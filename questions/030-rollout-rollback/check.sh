#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "image is back to nginx:1.27" "$(jp deploy checkout -n rollout '{.spec.template.spec.containers[0].image}')" nginx:1.27
eq "3 replicas available" "$(jp deploy checkout -n rollout '{.status.availableReplicas}')" 3
ok "deployment wasn't recreated (has more than one revision)" test "$(jp deploy checkout -n rollout '{.metadata.annotations.deployment\.kubernetes\.io/revision}')" -ge 3
result
