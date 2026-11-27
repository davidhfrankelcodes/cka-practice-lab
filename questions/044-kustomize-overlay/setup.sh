#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl delete ns kust-prod --ignore-not-found --wait
rm -rf "$ANS/base" "$ANS/overlays"; provide_files
setup_done
