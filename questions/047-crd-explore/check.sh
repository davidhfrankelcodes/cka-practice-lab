#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "crds.txt lists the cert.example.io CRDs" "$(sort "$ANS/crds.txt" 2>/dev/null | grep -v '^\s*$' | tr '\n' ' ')" "certificates.cert.example.io clusterissuers.cert.example.io issuers.cert.example.io "
ok "subject.txt has the field documentation" grep -q 'CKA-MARKER-7731' "$ANS/subject.txt"
ok "subject.txt is for the Certificate kind" grep -q 'KIND:.*Certificate' "$ANS/subject.txt"
result
