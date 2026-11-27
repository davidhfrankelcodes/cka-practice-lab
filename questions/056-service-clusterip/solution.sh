#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n net-expose expose deploy api --name=api-svc --port=8080 --target-port=80
kubectl -n net-expose exec client -- wget -qO- -T 3 http://api-svc:8080
