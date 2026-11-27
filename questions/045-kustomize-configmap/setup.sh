#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl delete ns kust-dev --ignore-not-found --wait
rm -rf "$ANS/app"; provide_files
setup_done
