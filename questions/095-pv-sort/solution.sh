#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl get pv -l tier=archive --sort-by=.spec.capacity.storage
kubectl get pv -l tier=archive --sort-by=.spec.capacity.storage -o custom-columns=NAME:.metadata.name --no-headers > "$ANS/pvs.txt"
