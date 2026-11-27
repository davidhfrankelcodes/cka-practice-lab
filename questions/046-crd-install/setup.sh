#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl delete crd backups.stable.example.com --ignore-not-found --wait
reset_ns crd-demo
provide_files
setup_done
