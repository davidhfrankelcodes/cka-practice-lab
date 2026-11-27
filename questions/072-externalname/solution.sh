#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n ext create service externalname external-db --external-name=db.partner.example.com
# Resolves as a CNAME: external-db.ext.svc.cluster.local -> db.partner.example.com
