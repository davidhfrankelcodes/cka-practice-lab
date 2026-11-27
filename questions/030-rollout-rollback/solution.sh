#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n rollout rollout status deploy checkout   -> waiting...; pods in ImagePullBackOff
# kubectl -n rollout rollout history deploy checkout
kubectl -n rollout rollout undo deploy checkout
kubectl -n rollout rollout status deploy checkout --timeout=120s
