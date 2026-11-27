#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns projected
kubectl -n projected create configmap app-cfg --from-literal=app.properties='threads=4'
kubectl -n projected create secret generic app-sec --from-literal=api-key=k-123-cka
setup_done
