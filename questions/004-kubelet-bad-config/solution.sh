#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-worker
#   systemctl status kubelet          -> crash loop (activating / auto-restart)
#   journalctl -u kubelet -n 30       -> "unable to load client CA file /etc/kubernetes/pki/ca-cert.pem: no such file"
#   systemctl cat kubelet             -> config comes from --config=/var/lib/kubelet/config.yaml
#   ls /etc/kubernetes/pki/           -> the CA is ca.crt
node $W1 "sed -i 's#clientCAFile: .*#clientCAFile: /etc/kubernetes/pki/ca.crt#' /var/lib/kubelet/config.yaml && systemctl restart kubelet"
kubectl wait --for=condition=Ready node/cka-worker --timeout=120s
