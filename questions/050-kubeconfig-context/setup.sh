#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl config delete-context ops-admin || true
kubectl config use-context kind-cka
rm -f "${ANS:?}/contexts.txt"
setup_done
