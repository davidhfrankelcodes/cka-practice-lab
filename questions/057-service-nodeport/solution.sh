#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl expose can't set nodePort, so generate YAML and edit it, or patch afterwards:
kubectl -n nodeport expose deploy landing --type=NodePort --port=80 --dry-run=client -o yaml > "$ANS/landing-svc.yaml"
sed -i 's/^\(\s*\)targetPort: 80$/&\n\1nodePort: 30080/' "$ANS/landing-svc.yaml"
kubectl apply -f "$ANS/landing-svc.yaml"
sleep 3; curl -s http://localhost:30080 | head -4
