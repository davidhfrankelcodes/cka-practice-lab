#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "allow-monitoring exists" kubectl -n metrics-app get netpol allow-monitoring
ok "monitoring-sys can reach the exporter" reaches monitoring-sys client http://exporter.metrics-app nginx
not "other-team is blocked" reaches other-team client http://exporter.metrics-app nginx
result
