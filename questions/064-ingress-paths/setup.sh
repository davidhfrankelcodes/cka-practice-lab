#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns ing
for s in cart checkout; do kubectl -n ing create deployment $s --image=nginx:1.27; kubectl -n ing expose deploy $s --port=80; done
setup_done
