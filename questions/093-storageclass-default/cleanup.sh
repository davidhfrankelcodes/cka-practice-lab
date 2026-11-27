#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl annotate sc standard storageclass.kubernetes.io/is-default-class=true --overwrite
kubectl delete ns sc-test --ignore-not-found --wait
for pv in $(kubectl get pv -o jsonpath='{range .items[?(@.spec.storageClassName=="local-retain")]}{.metadata.name}{" "}{end}'); do kubectl delete pv "$pv" --wait=false; done
kubectl delete sc local-retain --ignore-not-found
