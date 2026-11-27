#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "API server answers" api_up 20
eq "ConfigMap restore-me/marker exists" "$(jp cm marker -n restore-me '{.data.restored}')" yes
ok "etcd data hostPath is /var/lib/etcd-restore" node $CP "grep -qE '^\s+path: /var/lib/etcd-restore$' /etc/kubernetes/manifests/etcd.yaml"
eq "etcd is Ready" "$(jp pod etcd-cka-control-plane -n kube-system '{.status.conditions[?(@.type=="Ready")].status}')" True
eq "all nodes Ready" "$(kubectl get nodes -o jsonpath='{.items[*].status.conditions[?(@.type=="Ready")].status}' | tr ' ' '\n' | sort -u)" True
result
