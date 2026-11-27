#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "secret secure-tls is type kubernetes.io/tls" "$(jp secret secure-tls -n ing-tls '{.type}')" kubernetes.io/tls
eq "secret holds the provided certificate" "$(jp secret secure-tls -n ing-tls '{.data.tls\.crt}' | base64 -d | openssl x509 -noout -fingerprint 2>/dev/null)" "$(openssl x509 -in "$ANS/tls.crt" -noout -fingerprint)"
eq "TLS for secure.example.com uses secure-tls" "$(jp ingress secure -n ing-tls '{.spec.tls[0].hosts[0]}:{.spec.tls[0].secretName}')" secure.example.com:secure-tls
eq "rule / -> web:80" "$(jp ingress secure -n ing-tls '{.spec.rules[0].host}{.spec.rules[0].http.paths[0].path}:{.spec.rules[0].http.paths[0].backend.service.name}:{.spec.rules[0].http.paths[0].backend.service.port.number}')" secure.example.com/:web:80
eq "ingress class nginx" "$(jp ingress secure -n ing-tls '{.spec.ingressClassName}')" nginx
result
