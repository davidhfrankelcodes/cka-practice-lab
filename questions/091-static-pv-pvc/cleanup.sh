#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete pv pv-logs --ignore-not-found --wait=false
