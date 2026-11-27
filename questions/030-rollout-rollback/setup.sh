#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns rollout
kubectl -n rollout create deployment checkout --image=nginx:1.27 --replicas=3
wait_deploy rollout checkout
kubectl -n rollout set image deploy/checkout nginx=nginx:1.27-hotfix
setup_done
