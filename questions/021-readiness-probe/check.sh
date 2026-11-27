#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "readiness probe still configured" test -n "$(jp deploy catalog -n ready '{.spec.template.spec.containers[0].readinessProbe}')"
eq "2 replicas ready" "$(jp deploy catalog -n ready '{.status.readyReplicas}')" 2
ok "Service catalog has endpoints" test -n "$(jp endpointslices -n ready -l kubernetes.io/service-name=catalog '{.items[*].endpoints[?(@.conditions.ready==true)].addresses[0]}')"
result
