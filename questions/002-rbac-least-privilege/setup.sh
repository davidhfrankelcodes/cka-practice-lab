#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl delete clusterrole node-reader --ignore-not-found
kubectl delete clusterrolebinding deployer-node-reader --ignore-not-found
reset_ns ops
kubectl -n ops create sa deployer
kubectl -n ops create rolebinding deployer-legacy --clusterrole=admin --serviceaccount=ops:deployer
setup_done
