#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
export -f fetch in_pod
eq "deployment pod labels unchanged" "$(jp deploy webapp -n svc-sel '{.spec.template.metadata.labels}')" '{"app":"webapp"}'
ok "service webapp-svc has endpoints" test -n "$(jp endpointslices -n svc-sel -l kubernetes.io/service-name=webapp-svc '{.items[*].endpoints[*].addresses[0]}')"
ok "client gets the nginx page from http://webapp-svc" bash -c "fetch svc-sel client http://webapp-svc | grep -q 'Welcome to nginx'"
result
