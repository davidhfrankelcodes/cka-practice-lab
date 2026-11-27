#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete gatewayclass cka-headers --ignore-not-found
