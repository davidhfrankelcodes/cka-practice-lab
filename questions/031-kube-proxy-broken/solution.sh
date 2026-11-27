#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n kube-system get pods -l k8s-app=kube-proxy   -> CrashLoopBackOff
# kubectl -n kube-system logs -l k8s-app=kube-proxy       -> invalid value for mode "ipvs-nft"
# kubectl -n kube-system get ds kube-proxy -o yaml        -> config comes from ConfigMap kube-proxy (config.conf)
kubectl -n kube-system get cm kube-proxy -o yaml | sed -E 's/^    mode: .*/    mode: "iptables"/' | kubectl apply -f -
kubectl -n kube-system delete pod -l k8s-app=kube-proxy    # pods only read the config at startup
kubectl -n kube-system rollout status ds kube-proxy --timeout=120s
