#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl -n kube-system get cm kube-proxy-cka-backup >/dev/null 2>&1 || \
  kubectl -n kube-system get cm kube-proxy -o yaml | sed 's/^  name: kube-proxy$/  name: kube-proxy-cka-backup/' | grep -v -E "^  (resourceVersion|uid|creationTimestamp):" | kubectl apply -f -
kubectl -n kube-system get cm kube-proxy -o yaml | sed -E 's/^    mode: .*/    mode: "ipvs-nft"/' | kubectl apply -f -
kubectl -n kube-system delete pod -l k8s-app=kube-proxy
sleep 15
setup_done
