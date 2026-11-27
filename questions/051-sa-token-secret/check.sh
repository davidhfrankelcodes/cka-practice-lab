#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "Secret type" "$(jp secret builder-token -n ci '{.type}')" kubernetes.io/service-account-token
eq "Secret is for builder" "$(jp secret builder-token -n ci '{.metadata.annotations.kubernetes\.io/service-account\.name}')" builder
ok "token.txt is not empty" test -s "$ANS/token.txt"
# use only the token (a kubeconfig's client certificate would take precedence)
server=$(kubectl config view --minify -o jsonpath='{.clusters[0].cluster.server}')
tok=$(filetrim "$ANS/token.txt"); who=; [[ -n $tok ]] && who=$(kubectl --kubeconfig=/dev/null --server="$server" --insecure-skip-tls-verify --token="$tok" auth whoami -o jsonpath="{.status.userInfo.username}" </dev/null 2>/dev/null)
eq "token.txt authenticates as ci:builder" "$who" system:serviceaccount:ci:builder
result
