#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl label node $W1 accelerator- zone-
kubectl label node $W2 accelerator- zone-
