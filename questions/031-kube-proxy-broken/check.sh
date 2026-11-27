#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "kube-proxy DaemonSet fully ready" "$(jp ds kube-proxy -n kube-system '{.status.numberReady}/{.status.desiredNumberScheduled}')" 3/3
ok "kube-proxy mode is valid" bash -c "kubectl -n kube-system get cm kube-proxy -o jsonpath='{.data.config\.conf}' | grep -E '^mode: \"?(iptables|nftables|ipvs)?\"?$'"
result
