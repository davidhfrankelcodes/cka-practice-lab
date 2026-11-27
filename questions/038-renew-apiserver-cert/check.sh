#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
start=$(cat "$CKA_ROOT/.cka/038-start" 2>/dev/null || echo 9999999999)
renewed=$(( start + 365*86400 - 60 ))    # a renewed cert expires one year after renewal
na() { date -u -d "$(node $CP "$1" | sed 's/notAfter=//')" +%s 2>/dev/null || echo 0; }
ok "/opt/certs-before.txt has kubeadm's expiry table" node $CP "grep -q 'CERTIFICATE' /opt/certs-before.txt && grep -q apiserver /opt/certs-before.txt"
ok "apiserver.crt on disk was renewed" test "$(na 'openssl x509 -in /etc/kubernetes/pki/apiserver.crt -noout -enddate')" -ge "$renewed"
ok "API server serves the renewed certificate" test "$(na 'echo | openssl s_client -connect 127.0.0.1:6443 2>/dev/null | openssl x509 -noout -enddate')" -ge "$renewed"
ok "apiserver-kubelet-client was not renewed" test "$(na 'openssl x509 -in /etc/kubernetes/pki/apiserver-kubelet-client.crt -noout -enddate')" -lt "$renewed"
result
