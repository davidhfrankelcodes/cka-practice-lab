#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "web reaches http://orders" reaches orders web http://orders nginx
not "scanner is blocked" reaches orders scanner http://orders nginx
eq "default-deny unchanged" "$(jp netpol default-deny -n orders '{.spec.podSelector}{.spec.policyTypes}')" '{}["Ingress"]'
result
