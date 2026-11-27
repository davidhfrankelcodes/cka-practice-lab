#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "policy selects all pods for Ingress" "$(jp netpol deny-all-ingress -n secure '{.spec.podSelector}{.spec.policyTypes}')" '{}["Ingress"]'
not "secure-client can't reach vault" reaches secure-client client http://vault.secure nginx
not "pods inside secure can't reach vault either" reaches secure client http://vault nginx
ok "pods in secure can still reach out" reaches secure client http://web.secure-client nginx
result
