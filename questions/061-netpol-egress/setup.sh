#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns egress-lab
for a in db web; do kubectl -n egress-lab create deployment $a --image=nginx:1.27; kubectl -n egress-lab expose deploy $a --port=80; done
client_pod egress-lab restricted app=restricted
wait_deploy egress-lab db web
setup_done
