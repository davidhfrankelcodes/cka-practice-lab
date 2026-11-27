#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "api-svc is ClusterIP" "$(jp svc api-svc -n net-expose '{.spec.type}')" ClusterIP
eq "api-svc port 8080" "$(jp svc api-svc -n net-expose '{.spec.ports[0].port}')" 8080
ok "client gets the page at http://api-svc:8080" reaches net-expose client http://api-svc:8080 'It works'
result
