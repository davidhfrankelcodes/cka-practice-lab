#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# -c picks the container; without it kubectl uses the default container (and tells you which)
kubectl -n logs logs log-gen -c app | grep ERROR > "$ANS/errors.txt"   # answers/017/errors.txt
