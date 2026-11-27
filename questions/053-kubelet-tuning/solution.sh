#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-worker2; vim /var/lib/kubelet/config.yaml and add/adjust (top-level keys of the KubeletConfiguration):
#   maxPods: 50
#   evictionHard:
#     memory.available: "200Mi"
node $W2 "sed -i '/^maxPods:/d' /var/lib/kubelet/config.yaml
          printf 'maxPods: 50\nevictionHard:\n  memory.available: \"200Mi\"\n' >> /var/lib/kubelet/config.yaml
          systemctl restart kubelet"
# Note: setting evictionHard replaces the defaults for the other signals.
sleep 15; kubectl get --raw /api/v1/nodes/cka-worker2/proxy/configz | grep -o '"maxPods":[0-9]*'
