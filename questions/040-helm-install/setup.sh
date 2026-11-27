#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl delete ns helm-web --ignore-not-found --wait
rm -rf "$ANS/webchart"; helm create "$ANS/webchart" >/dev/null
setup_done
