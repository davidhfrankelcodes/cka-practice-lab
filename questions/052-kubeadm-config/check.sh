#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
cfg=$(jp cm kubeadm-config -n kube-system '{.data.ClusterConfiguration}')
v() { awk -v k="$1" '$1==k":" {print $2}' <<<"$cfg" | tr -d '"'; }
want=$(printf '%s\n%s\n%s\n%s' "$(v serviceSubnet)" "$(v podSubnet)" "$(v kubernetesVersion)" "$(v controlPlaneEndpoint)")
eq "cluster.txt matches kubeadm-config" "$(grep -v '^\s*$' "$ANS/cluster.txt" 2>/dev/null | tr -d ' ')" "$want"
result
