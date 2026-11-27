#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl drain cka-worker2 --ignore-daemonsets --delete-emptydir-data --force
# --force is needed for the bare pod "scratch" (no controller will recreate it);
# --delete-emptydir-data because it uses an emptyDir.
kubectl -n drain rollout status deploy web --timeout=120s
