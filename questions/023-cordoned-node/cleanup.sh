#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl uncordon $W2
