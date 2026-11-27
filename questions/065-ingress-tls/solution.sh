#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n ing-tls create secret tls secure-tls --cert="$ANS/tls.crt" --key="$ANS/tls.key"
kubectl -n ing-tls create ingress secure --class=nginx \
  --rule="secure.example.com/*=web:80,tls=secure-tls"
kubectl -n ing-tls get ingress secure -o yaml
