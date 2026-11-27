#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "image is nginx:1.27" "$(jp deploy frontend -n frontend '{.spec.template.spec.containers[0].image}')" nginx:1.27
eq "2 replicas available" "$(jp deploy frontend -n frontend '{.status.availableReplicas}')" 2
result
