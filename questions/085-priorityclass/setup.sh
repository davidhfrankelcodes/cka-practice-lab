#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl delete priorityclass critical-batch --ignore-not-found
reset_ns prio
setup_done
