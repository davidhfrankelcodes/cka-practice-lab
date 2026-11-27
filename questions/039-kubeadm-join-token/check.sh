#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "join.sh contains a kubeadm join command" file_has "$ANS/join.sh" '^kubeadm join [^ ]+:6443 '
ok "join.sh includes the CA cert hash" file_has "$ANS/join.sh" 'discovery-token-ca-cert-hash sha256:[0-9a-f]{64}'
tok=$(grep -oE -- '--token [a-z0-9]{6}\.[a-z0-9]{16}' "$ANS/join.sh" 2>/dev/null | awk '{print $2}')
ok "token in join.sh exists in the cluster" test -n "$tok" -a -n "$(jp secret -n kube-system bootstrap-token-${tok%%.*} '{.metadata.name}')"
exp=$(jp secret -n kube-system "bootstrap-token-${tok%%.*}" '{.data.expiration}' | base64 -d 2>/dev/null)
left=$(( $(date -d "${exp:-1970-01-01}" +%s) - $(date +%s) ))
ok "token expires in about 2 hours" test "$left" -gt 5400 -a "$left" -le 7300
result
