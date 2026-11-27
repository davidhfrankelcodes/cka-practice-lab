#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "legacy.internal resolves to 10.10.10.10" bash -c "kubectl -n dns-custom exec client -- nslookup legacy.internal | grep -q 'Address: 10.10.10.10'"
ok "cluster DNS still works" kubectl -n dns-custom exec client -- nslookup kubernetes.default.svc.cluster.local
eq "CoreDNS pods ready" "$(jp deploy coredns -n kube-system '{.status.readyReplicas}')" 2
result
