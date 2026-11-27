#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
SA=system:serviceaccount:monitoring
eq "lister runs as pod-lister" "$(jp deploy lister -n monitoring '{.spec.template.spec.serviceAccountName}')" pod-lister
eq "pod-lister can list pods in monitoring" "$(can list pods -n monitoring --as=$SA:pod-lister)" yes
eq "pod-lister can't delete pods" "$(can delete pods -n monitoring --as=$SA:pod-lister)" no
eq "default SA still can't list pods" "$(can list pods -n monitoring --as=$SA:default)" no
eq "running pod uses pod-lister" "$(kubectl -n monitoring get pod -l app=lister --field-selector=status.phase=Running -o jsonpath='{.items[*].spec.serviceAccountName}' | tr ' ' '\n' | sort -u)" pod-lister
result
