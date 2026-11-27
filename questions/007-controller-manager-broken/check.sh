#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "kube-controller-manager is Ready" "$(jp pod kube-controller-manager-cka-control-plane -n kube-system '{.status.conditions[?(@.type=="Ready")].status}')" True
ok "controller-manager image name is correct" node $CP "grep -q 'image: registry.k8s.io/kube-controller-manager:' /etc/kubernetes/manifests/kube-controller-manager.yaml"
eq "deployment api has 2 available replicas" "$(jp deploy api -n cm '{.status.availableReplicas}')" 2
result
