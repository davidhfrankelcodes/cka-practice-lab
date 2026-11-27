#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl describe node cka-worker2   -> Ready=False, "container runtime is down" / "PLEG is not healthy"
# ssh cka-worker2
#   systemctl status kubelet          -> running, but journalctl -u kubelet shows "connect: no such file ... containerd.sock"
#   systemctl status containerd       -> inactive (dead), disabled
node $W2 "systemctl enable --now containerd"
kubectl wait --for=condition=Ready node/cka-worker2 --timeout=180s
