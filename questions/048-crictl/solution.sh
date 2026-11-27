#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-worker
#   crictl pods --name probe-target                 -> pod sandbox ID
#   crictl ps --pod <pod-id> --name app             -> container ID (truncated); -q or --no-trunc gives the full one
node $W1 'crictl ps --name app --pod $(crictl pods --name probe-target -q) -q' > "$ANS/container-id.txt"
#   crictl version                                  -> RuntimeName: containerd, RuntimeVersion: v2.x
node $W1 'crictl version | grep -E "RuntimeName|RuntimeVersion"' > "$ANS/runtime.txt"
cat "$ANS"/container-id.txt "$ANS"/runtime.txt
