#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "release web is deployed in helm-web" "$(helm -n helm-web status web -o json 2>/dev/null | grep -o '"status":"[a-z]*"' | head -1)" '"status":"deployed"'
d=$(kubectl -n helm-web get deploy -l app.kubernetes.io/instance=web -o name | head -1)
eq "deployment has 2 replicas" "$(jp ${d:-deploy/none} -n helm-web '{.spec.replicas}')" 2
eq "image is nginx:1.27" "$(jp ${d:-deploy/none} -n helm-web '{.spec.template.spec.containers[0].image}')" nginx:1.27
eq "2 replicas available" "$(jp ${d:-deploy/none} -n helm-web '{.status.availableReplicas}')" 2
result
