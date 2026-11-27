#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete priorityclass critical-batch --ignore-not-found
