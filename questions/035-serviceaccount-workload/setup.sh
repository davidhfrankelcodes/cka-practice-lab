#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns monitoring
kubectl -n monitoring create deployment lister --image=busybox:1.37 -- sleep infinity
setup_done
