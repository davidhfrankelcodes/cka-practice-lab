#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "service port is still 8080" "$(jp svc shop -n svc-port '{.spec.ports[0].port}')" 8080
export -f fetch in_pod
ok "client gets the page from http://shop:8080" bash -c "fetch svc-port client http://shop:8080 | grep -q 'It works'"
result
