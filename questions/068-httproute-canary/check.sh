#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "attached to gw" "$(jp httproute web -n canary '{.spec.parentRefs[0].name}')" gw
eq "hostname" "$(jp httproute web -n canary '{.spec.hostnames[0]}')" canary.example.com
b=$(kubectl -n canary get httproute web -o jsonpath='{range .spec.rules[0].backendRefs[*]}{.name}:{.port}:{.weight}{" "}{end}' 2>/dev/null | tr ' ' '\n' | sort | tr '\n' ' ')
eq "backends web-v1 80 / web-v2 20 (one rule)" "$b" "web-v1:80:80 web-v2:80:20 "
result
