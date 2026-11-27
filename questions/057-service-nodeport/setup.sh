#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl get svc -A -o jsonpath='{range .items[?(@.spec.ports[0].nodePort==30080)]}{.metadata.namespace}{" "}{.metadata.name}{"\n"}{end}' | while read -r ns n; do kubectl -n "$ns" delete svc "$n"; done
reset_ns nodeport
kubectl -n nodeport create deployment landing --image=nginx:1.27
setup_done
