#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
R=(httproute app-route -n migrate)
eq "attached to main-gw listener https" "$(jp "${R[@]}" '{.spec.parentRefs[0].name}/{.spec.parentRefs[0].sectionName}')" main-gw/https
eq "hostname app.example.com" "$(jp "${R[@]}" '{.spec.hostnames[*]}')" app.example.com
routes=$(kubectl -n migrate get httproute app-route -o jsonpath='{range .spec.rules[*]}{range .matches[*]}{.path.type}:{.path.value}{end}={.backendRefs[0].name}:{.backendRefs[0].port}{"\n"}{end}' 2>/dev/null | sort | tr '\n' ' ')
eq "routes /api -> api:8080 and / -> frontend:80" "$routes" "PathPrefix:/=frontend:80 PathPrefix:/api=api:8080 "
not "Ingress legacy deleted" kubectl -n migrate get ingress legacy
result
