#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns frontend
kubectl -n frontend create deployment frontend --image=ngnix:1.27 --replicas=2
setup_done
