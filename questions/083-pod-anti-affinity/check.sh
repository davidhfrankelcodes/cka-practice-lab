#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
P='{.spec.template.spec.affinity.podAntiAffinity.requiredDuringSchedulingIgnoredDuringExecution[0]'
eq "required anti-affinity on kubernetes.io/hostname" "$(jp deploy cache -n spread "$P.topologyKey}")" kubernetes.io/hostname
eq "selector matches the cache pods" "$(jp deploy cache -n spread "$P.labelSelector.matchLabels.app}")" cache
eq "3 replicas requested" "$(jp deploy cache -n spread '{.spec.replicas}')" 3
eq "2 pods running, on different nodes" "$(kubectl -n spread get pod -l app=cache --field-selector=status.phase=Running -o jsonpath='{.items[*].spec.nodeName}' | tr ' ' '\n' | sort -u | wc -l)" 2
eq "third pod Pending (no free node)" "$(kubectl -n spread get pod -l app=cache --field-selector=status.phase=Pending -o name | wc -l)" 1
result
