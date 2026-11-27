#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ip=$(jp pod worker -n dns-names '{.status.podIP}')
eq "svc.txt" "$(filetrim "$ANS/svc.txt" | sed 's/\.$//')" api.dns-names.svc.cluster.local
eq "pod.txt" "$(filetrim "$ANS/pod.txt" | sed 's/\.$//')" "${ip//./-}.dns-names.pod.cluster.local"
result
