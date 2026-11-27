#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n svc-sel get endpointslices -l kubernetes.io/service-name=webapp-svc  -> no endpoints
# kubectl -n svc-sel get svc webapp-svc -o wide   -> selector app=web-app
# kubectl -n svc-sel get pods --show-labels       -> pods are labelled app=webapp
kubectl -n svc-sel patch svc webapp-svc -p '{"spec":{"selector":{"app":"webapp"}}}'
kubectl -n svc-sel exec client -- wget -qO- -T 3 http://webapp-svc | head -4
