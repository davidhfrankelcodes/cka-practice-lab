#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
if kubectl -n kube-system get cm coredns-cka-backup >/dev/null 2>&1; then
  kubectl -n kube-system get cm coredns-cka-backup -o yaml | sed 's/^  name: coredns-cka-backup$/  name: coredns/' | grep -v -E '^  (resourceVersion|uid|creationTimestamp):' | kubectl apply -f -
  kubectl -n kube-system delete cm coredns-cka-backup
  kubectl -n kube-system rollout restart deploy coredns
fi
