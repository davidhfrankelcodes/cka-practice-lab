#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "legacy-backend has no selector" "$(jp svc legacy-backend -n legacy-ep '{.spec.selector}')" ""
eq "legacy-vm still has no labels" "$(jp pod legacy-vm -n legacy-ep '{.metadata.labels}')" ""
ok "client reaches http://legacy-backend" reaches legacy-ep client http://legacy-backend nginx
result
