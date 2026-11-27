#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "image nginx:1.28" "$(jp deploy web -n rollout-ops '{.spec.template.spec.containers[0].image}')" nginx:1.28
eq "5 replicas available" "$(jp deploy web -n rollout-ops '{.status.availableReplicas}')" 5
ok "history shows the change cause" bash -c "kubectl -n rollout-ops rollout history deploy web | grep -q 'upgrade to 1.28'"
ok "history.txt saved with the change cause" grep -q 'upgrade to 1.28' "$ANS/history.txt"
result
