#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl apply -f "$ANS/backup-crd.yaml"
kubectl explain backup.spec           # discover the fields
kubectl apply -f - <<'YAML'
apiVersion: stable.example.com/v1
kind: Backup
metadata:
  name: nightly
  namespace: crd-demo
spec:
  schedule: "0 2 * * *"
  retentionDays: 7
YAML
kubectl -n crd-demo get bk
