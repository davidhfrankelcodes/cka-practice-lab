#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl delete sc local-retain --ignore-not-found
kubectl annotate sc standard storageclass.kubernetes.io/is-default-class=true --overwrite
reset_ns sc-test
setup_done
