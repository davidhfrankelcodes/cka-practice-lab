#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns ci; rm -f "${ANS:?}/token.txt"
kubectl -n ci create sa builder
setup_done
