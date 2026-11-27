#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "release shop is deployed" "$(helm -n helm-shop status shop -o json 2>/dev/null | grep -o '"status":"[a-z]*"' | head -1)" '"status":"deployed"'
ok "latest revision is a rollback to revision 1" bash -c "helm -n helm-shop history shop --max 1 | tail -1 | grep -q 'Rollback to 1'"
eq "image is nginx:1.27" "$(jp deploy shop-shopchart -n helm-shop '{.spec.template.spec.containers[0].image}')" nginx:1.27
eq "deployment available" "$(jp deploy shop-shopchart -n helm-shop '{.status.availableReplicas}')" 1
result
