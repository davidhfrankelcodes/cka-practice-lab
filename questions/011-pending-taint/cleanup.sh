#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl taint node $W2 maintenance- || true
