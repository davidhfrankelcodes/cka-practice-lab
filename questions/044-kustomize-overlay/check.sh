#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "overlay builds" kubectl kustomize "$ANS/overlays/prod"
eq "deployment web has 3 replicas" "$(jp deploy web -n kust-prod '{.spec.replicas}')" 3
eq "image nginx:1.28" "$(jp deploy web -n kust-prod '{.spec.template.spec.containers[0].image}')" nginx:1.28
eq "deployment labelled env=prod" "$(jp deploy web -n kust-prod '{.metadata.labels.env}')" prod
eq "service labelled env=prod" "$(jp svc web -n kust-prod '{.metadata.labels.env}')" prod
eq "3 replicas available" "$(jp deploy web -n kust-prod '{.status.availableReplicas}')" 3
ok "base left unchanged" grep -q 'replicas: 1' "$ANS/base/deployment.yaml"
result
