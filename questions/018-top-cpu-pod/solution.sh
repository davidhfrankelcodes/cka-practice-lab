#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# Note the label filter: idle-heavy burns more CPU but isn't app=batch.
until kubectl -n metrics top pod -l app=batch >/dev/null 2>&1; do sleep 10; done
kubectl -n metrics top pod -l app=batch --sort-by=cpu --no-headers | head -1 | awk '{print $1}' > "$ANS/top-pod.txt"
