#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl taint node $W1 dedicated- || true
