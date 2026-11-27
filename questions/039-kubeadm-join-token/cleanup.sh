#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
tok=$(grep -oE -- '--token [a-z0-9.]+' "$ANS/join.sh" 2>/dev/null | awk '{print $2}')
[[ -n $tok ]] && node $CP "kubeadm token delete $tok"
true
