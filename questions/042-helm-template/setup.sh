#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
rm -rf "$ANS/webchart" "$ANS/preview.yaml"; helm create "$ANS/webchart" >/dev/null
helm uninstall preview -n default 2>/dev/null || true
setup_done
