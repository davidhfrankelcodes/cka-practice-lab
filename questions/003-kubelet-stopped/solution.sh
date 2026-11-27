#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-worker
#   systemctl status kubelet      -> inactive (dead), and "disabled" in the Loaded: line
node $W1 "systemctl enable --now kubelet"
kubectl wait --for=condition=Ready node/cka-worker --timeout=120s
