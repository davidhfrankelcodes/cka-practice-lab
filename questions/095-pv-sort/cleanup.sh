#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete pv -l cka-q=095 --ignore-not-found --wait=false
