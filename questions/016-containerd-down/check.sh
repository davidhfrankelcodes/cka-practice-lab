#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "node cka-worker2 is Ready" "$(node_ready $W2)" True
ok "containerd is active" node $W2 systemctl is-active containerd
ok "containerd is enabled" node $W2 systemctl is-enabled containerd
result
