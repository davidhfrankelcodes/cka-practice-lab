#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "Service db selects the db pods" "$(jp svc db -n init '{.spec.selector.app}')" db
eq "Service db port 6379" "$(jp svc db -n init '{.spec.ports[0].port}')" 6379
ok "Service db has endpoints" test -n "$(jp endpointslices -n init -l kubernetes.io/service-name=db '{.items[*].endpoints[*].addresses[0]}')"
eq "app is available" "$(jp deploy app -n init '{.status.availableReplicas}')" 1
result
