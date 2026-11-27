#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "partners/gateway gets through" reaches partners gateway http://api.payments nginx
not "partners/other is blocked" reaches partners other http://api.payments nginx
not "partners-untrusted/gateway is blocked" reaches partners-untrusted gateway http://api.payments nginx
result
