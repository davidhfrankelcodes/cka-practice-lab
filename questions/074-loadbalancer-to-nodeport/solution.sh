#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n lb patch svc public --type=json -p '[
  {"op":"replace","path":"/spec/type","value":"NodePort"},
  {"op":"replace","path":"/spec/ports/0/nodePort","value":31080}]'
kubectl -n lb get svc public
