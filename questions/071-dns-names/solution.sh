#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# Service: <service>.<namespace>.svc.<cluster-domain>
echo api.dns-names.svc.cluster.local > "$ANS/svc.txt"
# Pod: <ip-with-dashes>.<namespace>.pod.<cluster-domain>
ip=$(kubectl -n dns-names get pod worker -o jsonpath='{.status.podIP}')
echo "${ip//./-}.dns-names.pod.cluster.local" > "$ANS/pod.txt"
kubectl -n dns-names exec worker -- nslookup "$(cat "$ANS/pod.txt")"
