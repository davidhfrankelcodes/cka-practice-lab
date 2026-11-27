#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl get crd -o name | grep 'cert.example.io$' | cut -d/ -f2 > "$ANS/crds.txt"
# (or: kubectl get crd | grep cert.example.io)
kubectl explain certificates.spec.subject > "$ANS/subject.txt"
