#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl delete csr jane --ignore-not-found
rm -f "${ANS:?}"/jane.*
reset_ns dev
kubectl -n dev create role dev-reader --verb=get,list,watch --resource=pods
kubectl -n dev run hello --image=nginx:1.27
setup_done
