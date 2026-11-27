#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "attached to gw" "$(jp httproute app -n headers '{.spec.parentRefs[0].name}')" gw
rules=$(kubectl -n headers get httproute app -o jsonpath='{range .spec.rules[*]}{range .matches[*].headers[*]}{.name}={.value}{end}->{.backendRefs[0].name}{"\n"}{end}' 2>/dev/null | sort | tr '\n' ' ')
eq "X-Env=beta -> beta, everything else -> stable" "$rules" "->stable X-Env=beta->beta "
result
