#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete ns local-pv --ignore-not-found --wait
kubectl delete pv fast-local --ignore-not-found --wait=false
kubectl delete sc local-storage --ignore-not-found
