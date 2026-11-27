#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete gatewayclass cka-migrate --ignore-not-found
