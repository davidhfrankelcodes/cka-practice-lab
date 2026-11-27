#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "Service db is headless" "$(jp svc db -n stateful '{.spec.clusterIP}')" None
eq "Service db port 6379" "$(jp svc db -n stateful '{.spec.ports[0].port}')" 6379
ip=$(jp pod db-0 -n stateful '{.status.podIP}')
ok "db-0.db.stateful.svc.cluster.local resolves to db-0" bash -c "kubectl -n stateful exec client -- nslookup db-0.db.stateful.svc.cluster.local | grep -q 'Address: ${ip:-none}'"
result
