#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl config get-contexts
kubectl config set-context ops-admin --cluster=kind-cka --user=kind-cka --namespace=ops-tools
kubectl config get-contexts -o name > "$ANS/contexts.txt"
