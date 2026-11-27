#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl create clusterrole secret-reader --verb=get,list,watch --resource=secrets
kubectl create clusterrolebinding auditors-secret-reader --clusterrole=secret-reader --group=auditors
kubectl auth can-i list secrets -A --as=anyone --as-group=auditors
