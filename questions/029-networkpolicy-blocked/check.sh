#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
export -f fetch in_pod
eq "default-deny unchanged" "$(jp netpol default-deny -n shop '{.spec.podSelector}{.spec.policyTypes}')" '{}["Ingress"]'
ok "NetworkPolicy allow-frontend exists" kubectl -n shop get netpol allow-frontend
ok "frontend can reach http://backend" bash -c "fetch shop frontend http://backend | grep -q nginx"
not "intruder is blocked from http://backend" bash -c "fetch shop intruder http://backend | grep -q nginx"
result
