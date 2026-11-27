#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n stateful get sts db -o jsonpath='{.spec.serviceName}'   -> db
kubectl -n stateful create service clusterip db --clusterip=None --tcp=6379:6379
# create service names the selector app=db, which matches the StatefulSet's pods
kubectl -n stateful exec client -- nslookup db-0.db.stateful.svc.cluster.local
