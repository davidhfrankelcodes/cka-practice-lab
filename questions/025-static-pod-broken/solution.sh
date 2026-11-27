#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-worker
#   grep staticPodPath /var/lib/kubelet/config.yaml   -> /etc/kubernetes/manifests
#   journalctl -u kubelet | grep static-web           -> could not process manifest ... unknown field "contianers"
node $W1 "sed -i 's/contianers:/containers:/' /etc/kubernetes/manifests/static-web.yaml"
for _ in $(seq 30); do kubectl get pod static-web-cka-worker >/dev/null 2>&1 && break; sleep 3; done
kubectl wait --for=condition=Ready pod/static-web-cka-worker --timeout=120s
