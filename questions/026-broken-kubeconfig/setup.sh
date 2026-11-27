#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl config view --raw --minify --context kind-cka | sed -E 's#(server: https://127.0.0.1:)[0-9]+#\16433#' > "$ANS/admin.kubeconfig"
setup_done
