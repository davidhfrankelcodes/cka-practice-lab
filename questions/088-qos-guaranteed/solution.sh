#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# Guaranteed = every container has CPU and memory limits, and requests equal to the limits.
kubectl -n qos set resources deploy ledger --requests=cpu=200m,memory=128Mi --limits=cpu=200m,memory=128Mi
kubectl -n qos rollout status deploy ledger --timeout=120s
kubectl -n qos get pods -o custom-columns=NAME:.metadata.name,QOS:.status.qosClass
