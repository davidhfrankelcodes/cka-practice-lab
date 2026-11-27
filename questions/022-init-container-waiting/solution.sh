#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n init logs deploy/app -c wait-for-db   -> "waiting for db" (nslookup db.init.svc.cluster.local fails)
kubectl -n init expose deploy db --port=6379
kubectl -n init rollout status deploy app --timeout=120s
