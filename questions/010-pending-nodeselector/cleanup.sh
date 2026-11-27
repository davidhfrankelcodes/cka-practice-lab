#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl label node $W2 disktype-
