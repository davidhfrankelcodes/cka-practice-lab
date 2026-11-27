#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns metrics-app monitoring-sys other-team
kubectl label ns monitoring-sys team=monitoring
kubectl -n metrics-app create deployment exporter --image=nginx:1.27; kubectl -n metrics-app expose deploy exporter --port=80
client_pod monitoring-sys; client_pod other-team
wait_deploy metrics-app exporter
setup_done
