#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "kubectl --kubeconfig answers/026/admin.kubeconfig get nodes works" kubectl --kubeconfig "$ANS/admin.kubeconfig" --request-timeout=5s get nodes
result
