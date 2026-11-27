#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
as=(--as=amy --as-group=auditors)
eq "auditors can list secrets in all namespaces" "$(can list secrets -A "${as[@]}")" yes
eq "auditors can get secrets in kube-system" "$(can get secrets -n kube-system "${as[@]}")" yes
eq "auditors can watch secrets" "$(can watch secrets -n default "${as[@]}")" yes
eq "auditors can't delete secrets" "$(can delete secrets -n default "${as[@]}")" no
eq "auditors can't read configmaps" "$(can get configmaps -n default "${as[@]}")" no
eq "binding subject is Group auditors" "$(jp clusterrolebinding auditors-secret-reader '{.subjects[0].kind}/{.subjects[0].name}')" Group/auditors
result
