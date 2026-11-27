#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# The CNI config on every node lives in /etc/cni/net.d (ssh cka-worker2; ls /etc/cni/net.d; cat it).
node $W2 'ls /etc/cni/net.d; cat /etc/cni/net.d/*.conflist | head -20'
# The plugin's DaemonSet is also visible: kubectl -n kube-system get ds   -> kindnet
echo kindnet > "$ANS/cni.txt"
kubectl get node cka-worker2 -o jsonpath='{.spec.podCIDR}' > "$ANS/podcidr.txt"
