#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "pod static-web-cka-worker is Running" "$(jp pod static-web-cka-worker -n default '{.status.phase}')" Running
eq "static-web uses nginx:1.27" "$(jp pod static-web-cka-worker -n default '{.spec.containers[0].image}')" nginx:1.27
ok "it's a static pod (owned by the node)" bash -c "kubectl get pod static-web-cka-worker -o jsonpath='{.metadata.ownerReferences[0].kind}' | grep -qx Node"
result
