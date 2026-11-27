#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns ing-tls
kubectl -n ing-tls create deployment web --image=nginx:1.27; kubectl -n ing-tls expose deploy web --port=80
openssl req -x509 -nodes -newkey rsa:2048 -days 30 -subj "/CN=secure.example.com" -keyout "$ANS/tls.key" -out "$ANS/tls.crt"
setup_done
