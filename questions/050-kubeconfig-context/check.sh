#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "ops-admin uses cluster kind-cka" "$(kubectl config view -o jsonpath='{.contexts[?(@.name=="ops-admin")].context.cluster}')" kind-cka
eq "ops-admin uses kind-cka's user" "$(kubectl config view -o jsonpath='{.contexts[?(@.name=="ops-admin")].context.user}')" "$(kubectl config view -o jsonpath='{.contexts[?(@.name=="kind-cka")].context.user}')"
eq "ops-admin namespace ops-tools" "$(kubectl config view -o jsonpath='{.contexts[?(@.name=="ops-admin")].context.namespace}')" ops-tools
eq "current context still kind-cka" "$(kubectl config current-context)" kind-cka
eq "contexts.txt lists all contexts" "$(sort "$ANS/contexts.txt" 2>/dev/null | tr -d ' ' | grep -v '^$')" "$(kubectl config get-contexts -o name | sort)"
result
