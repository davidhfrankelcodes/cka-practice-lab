#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "CRD backups.stable.example.com installed" kubectl get crd backups.stable.example.com
eq "Backup nightly schedule" "$(jp backups.stable.example.com nightly -n crd-demo '{.spec.schedule}')" "0 2 * * *"
eq "Backup nightly retentionDays" "$(jp backups.stable.example.com nightly -n crd-demo '{.spec.retentionDays}')" 7
result
