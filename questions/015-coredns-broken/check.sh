#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "Corefile serves the cluster.local zone" bash -c "kubectl -n kube-system get cm coredns -o jsonpath='{.data.Corefile}' | grep -q 'kubernetes cluster.local '"
eq "CoreDNS pods ready" "$(jp deploy coredns -n kube-system '{.status.readyReplicas}')" 2
ok "client resolves kubernetes.default.svc.cluster.local" kubectl -n dns-debug exec client -- nslookup kubernetes.default.svc.cluster.local
result
