#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns dns-debug
kubectl -n kube-system get cm coredns-cka-backup >/dev/null 2>&1 || \
  kubectl -n kube-system get cm coredns -o yaml | sed 's/^  name: coredns$/  name: coredns-cka-backup/' | grep -v -E '^  (resourceVersion|uid|creationTimestamp):' | kubectl apply -f -
kubectl -n kube-system get cm coredns -o yaml | sed 's/kubernetes cluster.local in-addr.arpa/kubernetes cluster.locl in-addr.arpa/' | kubectl apply -f -
kubectl -n kube-system rollout restart deploy coredns
kubectl -n kube-system rollout status deploy coredns --timeout=120s
kubectl -n dns-debug run client --image=busybox:1.37 --restart=Never -- sleep infinity
wait_ready pod/client -n dns-debug
setup_done
