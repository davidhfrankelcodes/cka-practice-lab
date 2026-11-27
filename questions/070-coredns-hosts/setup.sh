#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns dns-custom
kubectl -n kube-system get cm coredns-cka-backup >/dev/null 2>&1 || \
  kubectl -n kube-system get cm coredns -o yaml | sed 's/^  name: coredns$/  name: coredns-cka-backup/' | grep -v -E '^  (resourceVersion|uid|creationTimestamp):' | kubectl apply -f -
client_pod dns-custom
setup_done
