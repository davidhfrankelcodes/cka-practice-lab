#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "cni.txt names the CNI plugin" grep -qi kindnet "$ANS/cni.txt"
eq "podcidr.txt has cka-worker2's pod CIDR" "$(filetrim "$ANS/podcidr.txt")" "$(jp node $W2 '{.spec.podCIDR}')"
result
