#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "Gateway uses class cka-gateway" "$(jp gateway web-gw -n gw '{.spec.gatewayClassName}')" cka-gateway
eq "listener http: HTTP/80" "$(jp gateway web-gw -n gw '{.spec.listeners[?(@.name=="http")].protocol}/{.spec.listeners[?(@.name=="http")].port}')" HTTP/80
eq "HTTPRoute attached to web-gw" "$(jp httproute web-route -n gw '{.spec.parentRefs[0].name}')" web-gw
eq "hostname web.example.com" "$(jp httproute web-route -n gw '{.spec.hostnames[0]}')" web.example.com
eq "PathPrefix / -> web:80" "$(jp httproute web-route -n gw '{.spec.rules[0].matches[0].path.type}:{.spec.rules[0].matches[0].path.value}:{.spec.rules[0].backendRefs[0].name}:{.spec.rules[0].backendRefs[0].port}')" PathPrefix:/:web:80
result
