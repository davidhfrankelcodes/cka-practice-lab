#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "node cka-worker is Ready" "$(node_ready $W1)" True
ok "kubelet is active on cka-worker" node $W1 systemctl is-active kubelet
ok "kubelet is enabled on cka-worker (survives reboot)" node $W1 systemctl is-enabled kubelet
result
