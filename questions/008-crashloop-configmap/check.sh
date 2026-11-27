#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "deployment backend is available" "$(jp deploy backend -n crash '{.status.availableReplicas}')" 1
eq "container command unchanged" "$(jp deploy backend -n crash '{.spec.template.spec.containers[0].command[2]}')" 'cat /etc/app/app.conf && exec sleep 3600'
p=$(kubectl -n crash get pod -l app=backend --field-selector=status.phase=Running -o name 2>/dev/null | head -1)
ok "a running pod can read /etc/app/app.conf" kubectl -n crash exec "${p:-none}" -- cat /etc/app/app.conf
result
