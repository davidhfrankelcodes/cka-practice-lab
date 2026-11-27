#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n capacity describe pod -l app=analytics   -> "0/3 nodes are available: 3 Insufficient cpu"
kubectl -n capacity set resources deploy analytics -c worker --requests=cpu=100m
kubectl -n capacity rollout status deploy/analytics --timeout=120s
