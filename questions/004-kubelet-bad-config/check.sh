#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "node cka-worker is Ready" "$(node_ready $W1)" True
ok "kubelet config points clientCAFile at the cluster CA" node $W1 "grep -q 'clientCAFile: /etc/kubernetes/pki/ca.crt' /var/lib/kubelet/config.yaml"
ok "kubelet is enabled" node $W1 systemctl is-enabled kubelet
result
