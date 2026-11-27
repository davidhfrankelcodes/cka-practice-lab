#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "policyTypes is Egress" "$(jp netpol restricted-egress -n egress-lab '{.spec.policyTypes}')" '["Egress"]'
ok "restricted reaches http://db" reaches egress-lab restricted http://db nginx
not "restricted can't reach http://web" reaches egress-lab restricted http://web nginx
result
