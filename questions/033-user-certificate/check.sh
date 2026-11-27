#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
K=(kubectl --kubeconfig "$ANS/jane.kubeconfig" --request-timeout=5s)
eq "CSR jane is approved" "$(jp csr jane '{.status.conditions[0].type}')" Approved
eq "CSR jane signer" "$(jp csr jane '{.spec.signerName}')" kubernetes.io/kube-apiserver-client
ok "jane.crt exists" test -s "$ANS/jane.crt"
eq "kubeconfig current context is jane@kind-cka" "$(kubectl config --kubeconfig "$ANS/jane.kubeconfig" current-context 2>/dev/null)" jane@kind-cka
eq "kubeconfig authenticates as jane" "$("${K[@]}" auth whoami -o jsonpath='{.status.userInfo.username}' 2>/dev/null)" jane
ok "jane is in group developers" bash -c "kubectl --kubeconfig '$ANS/jane.kubeconfig' auth whoami -o jsonpath='{.status.userInfo.groups}' | grep -q developers"
ok "jane can list pods in dev" "${K[@]}" -n dev get pods
not "jane can't list pods in default" "${K[@]}" -n default get pods
result
