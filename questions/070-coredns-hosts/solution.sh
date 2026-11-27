#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n kube-system edit cm coredns   and add a hosts block inside the .:53 server block:
#     hosts {
#        10.10.10.10 legacy.internal
#        fallthrough
#     }
kubectl -n kube-system get cm coredns -o jsonpath='{.data.Corefile}' > "$ANS/Corefile"
awk '{print} /^[ \t]*ready[ \t]*$/ && !done {print "    hosts {\n       10.10.10.10 legacy.internal\n       fallthrough\n    }"; done=1}' "$ANS/Corefile" > "$ANS/Corefile.new"
kubectl -n kube-system create configmap coredns --from-file=Corefile="$ANS/Corefile.new" --dry-run=client -o yaml | kubectl apply -f -
# "fallthrough" passes other names on to the next plugins (kubernetes, forward).
kubectl -n kube-system rollout restart deploy coredns
kubectl -n kube-system rollout status deploy coredns --timeout=120s
kubectl -n dns-custom exec client -- nslookup legacy.internal
