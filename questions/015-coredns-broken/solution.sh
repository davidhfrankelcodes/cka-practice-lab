#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n dns-debug exec client -- nslookup kubernetes.default.svc.cluster.local   -> NXDOMAIN
# kubectl -n dns-debug exec client -- cat /etc/resolv.conf   -> nameserver 10.96.0.10 (CoreDNS), search *.cluster.local
# kubectl -n kube-system get cm coredns -o yaml     -> "kubernetes cluster.locl ..." (typo)
kubectl -n kube-system get cm coredns -o yaml | sed 's/kubernetes cluster.locl/kubernetes cluster.local/' | kubectl apply -f -
# The reload plugin picks the change up within ~30s; restarting is faster:
kubectl -n kube-system rollout restart deploy coredns
kubectl -n kube-system rollout status deploy coredns --timeout=120s
