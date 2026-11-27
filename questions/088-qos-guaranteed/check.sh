#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "pods are Guaranteed" "$(kubectl -n qos get pod -l app=ledger --field-selector=status.phase=Running -o jsonpath='{.items[*].status.qosClass}' | tr ' ' '\n' | sort -u)" Guaranteed
eq "2 replicas available" "$(jp deploy ledger -n qos '{.status.availableReplicas}')" 2
eq "no old pods left" "$(jp deploy ledger -n qos '{.status.replicas}')" 2
eq "cpu 200m" "$(jp deploy ledger -n qos '{.spec.template.spec.containers[0].resources.limits.cpu}')" 200m
eq "memory 128Mi" "$(jp deploy ledger -n qos '{.spec.template.spec.containers[0].resources.limits.memory}')" 128Mi
result
