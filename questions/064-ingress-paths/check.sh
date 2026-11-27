#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
r='{.spec.rules[0].http.paths[?(@.path=="'
eq "ingress class nginx" "$(jp ingress shop -n ing '{.spec.ingressClassName}')" nginx
eq "host shop.example.com" "$(jp ingress shop -n ing '{.spec.rules[0].host}')" shop.example.com
eq "/cart -> cart:80 (Prefix)" "$(jp ingress shop -n ing "${r}/cart\")].backend.service.name}:${r}/cart\")].backend.service.port.number}:${r}/cart\")].pathType}")" cart:80:Prefix
eq "/checkout -> checkout:80 (Prefix)" "$(jp ingress shop -n ing "${r}/checkout\")].backend.service.name}:${r}/checkout\")].backend.service.port.number}:${r}/checkout\")].pathType}")" checkout:80:Prefix
result
