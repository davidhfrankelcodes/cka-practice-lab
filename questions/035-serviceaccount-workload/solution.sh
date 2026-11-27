#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n monitoring create serviceaccount pod-lister
kubectl -n monitoring create role pod-lister --verb=get,list --resource=pods
kubectl -n monitoring create rolebinding pod-lister --role=pod-lister --serviceaccount=monitoring:pod-lister
kubectl -n monitoring set serviceaccount deploy lister pod-lister
kubectl -n monitoring rollout status deploy lister --timeout=120s
