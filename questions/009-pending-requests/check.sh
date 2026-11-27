#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "cpu request is 100m" "$(jp deploy analytics -n capacity '{.spec.template.spec.containers[0].resources.requests.cpu}')" 100m
eq "memory request unchanged (64Mi)" "$(jp deploy analytics -n capacity '{.spec.template.spec.containers[0].resources.requests.memory}')" 64Mi
eq "2 replicas ready" "$(jp deploy analytics -n capacity '{.status.readyReplicas}')" 2
result
