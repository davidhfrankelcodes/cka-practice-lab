#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl --kubeconfig answers/026/admin.kubeconfig get nodes   -> connection refused on 127.0.0.1:6433
# Find the real API endpoint:  kubectl cluster-info   (or: docker port cka-control-plane 6443)
port=$(docker port cka-control-plane 6443/tcp | head -1 | awk -F: '{print $NF}')
sed -i -E "s#(server: https://127.0.0.1:)[0-9]+#\1$port#" "$ANS/admin.kubeconfig"
kubectl --kubeconfig "$ANS/admin.kubeconfig" get nodes
