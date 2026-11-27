#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "3 pods scheduled and ready" "$(jp ds node-agent -n ds '{.status.desiredNumberScheduled}/{.status.numberReady}')" 3/3
ok "a pod runs on cka-control-plane" bash -c "kubectl -n ds get pods -o jsonpath='{.items[*].spec.nodeName}' | grep -q cka-control-plane"
ok "control-plane taint still present" bash -c "kubectl get node cka-control-plane -o jsonpath='{.spec.taints[*].key}' | grep -q node-role.kubernetes.io/control-plane"
result
