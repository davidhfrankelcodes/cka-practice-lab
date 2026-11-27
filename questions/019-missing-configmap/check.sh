#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "ConfigMap app-settings MODE" "$(jp cm app-settings -n cfg '{.data.MODE}')" production
eq "ConfigMap app-settings LOG_LEVEL" "$(jp cm app-settings -n cfg '{.data.LOG_LEVEL}')" info
eq "reporter is available" "$(jp deploy reporter -n cfg '{.status.availableReplicas}')" 1
ok "reporter logs show mode=production" bash -c "kubectl -n cfg logs deploy/reporter | grep -q 'mode=production level=info'"
result
