#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "landing is NodePort" "$(jp svc landing -n nodeport '{.spec.type}')" NodePort
eq "nodePort 30080" "$(jp svc landing -n nodeport '{.spec.ports[0].nodePort}')" 30080
ok "curl http://localhost:30080 returns the page" bash -c "curl -s -m 5 http://localhost:30080 | grep -q 'Welcome to nginx'"
result
