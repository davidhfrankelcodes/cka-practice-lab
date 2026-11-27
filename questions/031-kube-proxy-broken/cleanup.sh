#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
if kubectl -n kube-system get cm kube-proxy-cka-backup >/dev/null 2>&1; then
  kubectl -n kube-system get cm kube-proxy-cka-backup -o yaml | sed 's/^  name: kube-proxy-cka-backup$/  name: kube-proxy/' | grep -v -E "^  (resourceVersion|uid|creationTimestamp):" | kubectl apply -f -
  kubectl -n kube-system delete cm kube-proxy-cka-backup
  kubectl -n kube-system delete pod -l k8s-app=kube-proxy
fi
