#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete clusterrolebinding auditors-secret-reader --ignore-not-found
kubectl delete clusterrole secret-reader --ignore-not-found
