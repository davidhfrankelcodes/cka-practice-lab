#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
D=(deploy api -n deploy-strat)
eq "strategy RollingUpdate maxSurge 1 / maxUnavailable 0" "$(jp "${D[@]}" '{.spec.strategy.type} {.spec.strategy.rollingUpdate.maxSurge}/{.spec.strategy.rollingUpdate.maxUnavailable}')" "RollingUpdate 1/0"
eq "image nginx:1.28" "$(jp "${D[@]}" '{.spec.template.spec.containers[0].image}')" nginx:1.28
eq "4 replicas available" "$(jp "${D[@]}" '{.status.availableReplicas}')" 4
ok "updated in place (revision 2 or later)" test "$(jp "${D[@]}" '{.metadata.annotations.deployment\.kubernetes\.io/revision}')" -ge 2
result
