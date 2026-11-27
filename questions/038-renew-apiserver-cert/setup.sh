#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
node $CP "rm -f /opt/certs-before.txt"
date -u +%s > "$CKA_ROOT/.cka/038-start"
sleep 2
setup_done
