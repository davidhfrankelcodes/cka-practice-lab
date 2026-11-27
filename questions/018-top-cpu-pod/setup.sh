#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns metrics
rm -f "$ANS/top-pod.txt"
names=(batch-ingest batch-report batch-sync batch-thumbs)
hot=${names[$((RANDOM % 4))]}
echo "$hot" > "$CKA_ROOT/.cka/018-answer"
for n in "${names[@]}"; do
  cmd='exec sleep infinity'; [[ $n == "$hot" ]] && cmd='while :; do :; done'
  kubectl -n metrics run "$n" -l app=batch --image=busybox:1.37 --restart=Never \
    --overrides='{"spec":{"containers":[{"name":"c","image":"busybox:1.37","command":["sh","-c","'"$cmd"'"],"resources":{"limits":{"cpu":"300m"}}}]}}'
done
kubectl -n metrics run idle-heavy --image=busybox:1.37 --restart=Never -- sh -c 'while :; do :; done'
setup_done
