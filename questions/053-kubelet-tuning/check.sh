#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
cz=$(kubectl get --raw "/api/v1/nodes/$W2/proxy/configz" 2>/dev/null)
ok "running kubelet has maxPods 50" grep -q '"maxPods":50' <<<"$cz"
ok "running kubelet has evictionHard memory.available 200Mi" grep -q '"memory.available":"200Mi"' <<<"$cz"
eq "node reports 50 allocatable pods" "$(jp node $W2 '{.status.allocatable.pods}')" 50
eq "node is Ready" "$(node_ready $W2)" True
ok "set in /var/lib/kubelet/config.yaml" node $W2 "grep -q '^maxPods: 50' /var/lib/kubelet/config.yaml"
result
