#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "API server answers" api_up 20
ok "kube-apiserver uses the etcd client port 2379" node $CP "grep -q -- '--etcd-servers=https://127.0.0.1:2379' /etc/kubernetes/manifests/kube-apiserver.yaml"
eq "kube-apiserver pod is Running" "$(jp pod kube-apiserver-cka-control-plane -n kube-system '{.status.phase}')" Running
result
