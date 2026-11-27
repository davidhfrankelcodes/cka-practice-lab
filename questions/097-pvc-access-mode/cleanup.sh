#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete ns access --ignore-not-found --wait
kubectl delete pv shared-pv --ignore-not-found --wait=false
