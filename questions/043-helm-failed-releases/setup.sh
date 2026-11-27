#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
for ns in helm-x helm-y; do kubectl delete ns $ns --ignore-not-found --wait; done
rm -rf "$ANS/chart" "$ANS/failed.txt"; helm create "$ANS/chart" >/dev/null
helm install metrics-ui "$ANS/chart" -n helm-x --create-namespace --set image.tag=1.27
helm install billing "$ANS/chart" -n helm-x --set image.tag=1.27-missing --wait --timeout 20s || true
helm install old-dashboard "$ANS/chart" -n helm-y --create-namespace --set image.tag=0.0.0 --wait --timeout 20s || true
helm install search "$ANS/chart" -n helm-y --set image.tag=1.27
setup_done
