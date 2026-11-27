#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n crash logs deploy/backend --previous   -> "cat: can't open '/etc/app/app.conf'"
# kubectl -n crash get cm app-config -o yaml       -> the key is "app.config", so the file is /etc/app/app.config
# Fix: map the key to the expected file name with `items` (or add an app.conf key to the ConfigMap).
kubectl -n crash patch deploy backend --type=json -p '[{"op":"add","path":"/spec/template/spec/volumes/0/configMap/items","value":[{"key":"app.config","path":"app.conf"}]}]'
kubectl -n crash rollout status deploy/backend --timeout=120s
