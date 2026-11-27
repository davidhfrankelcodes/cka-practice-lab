#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "node cka-worker2 is Ready" "$(jp node $W2 '{.status.conditions[?(@.type=="Ready")].status}')" True
ok "kubelet is enabled on cka-worker2 (survives reboot)" node $W2 systemctl is-enabled kubelet
eq "pod q1-pod runs on cka-worker2" "$(jp pod q1-pod '{.spec.nodeName}/{.status.phase}')" "$W2/Running"
eq "pod q1-pod uses nginx:1.27" "$(jp pod q1-pod '{.spec.containers[0].image}')" nginx:1.27
result
