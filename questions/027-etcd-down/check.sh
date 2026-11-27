#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "API server answers" api_up 30
ok "etcd uses /etc/kubernetes/pki/etcd/server.crt" node $CP "grep -q -- '--cert-file=/etc/kubernetes/pki/etcd/server.crt' /etc/kubernetes/manifests/etcd.yaml"
eq "etcd pod is Ready" "$(jp pod etcd-cka-control-plane -n kube-system '{.status.conditions[?(@.type=="Ready")].status}')" True
result
