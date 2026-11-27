#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "preview.yaml exists" test -s "$ANS/preview.yaml"
ok "it contains Deployment preview-webchart" bash -c "grep -A3 '^kind: Deployment' '$ANS/preview.yaml' | grep -q 'name: preview-webchart'"
ok "the Service is type NodePort" grep -q 'type: NodePort' "$ANS/preview.yaml"
not "nothing installed (no release preview)" bash -c "helm list -A -q | grep -qx preview"
result
