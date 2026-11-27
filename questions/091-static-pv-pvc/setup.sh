#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns storage-static
kubectl delete pv pv-logs --ignore-not-found --wait
setup_done
