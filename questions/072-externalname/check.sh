#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "type ExternalName" "$(jp svc external-db -n ext '{.spec.type}')" ExternalName
eq "externalName" "$(jp svc external-db -n ext '{.spec.externalName}')" db.partner.example.com
result
