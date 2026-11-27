#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
for c in certificates issuers clusterissuers; do kubectl delete crd $c.cert.example.io --ignore-not-found --wait=false; done
kubectl delete crd others.other.example.io --ignore-not-found --wait=false
