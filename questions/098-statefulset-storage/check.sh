#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "Service kv headless" "$(jp svc kv -n sts-storage '{.spec.clusterIP}')" None
eq "2 replicas ready" "$(jp sts kv -n sts-storage '{.status.readyReplicas}')" 2
eq "PVC data-kv-0 Bound" "$(jp pvc data-kv-0 -n sts-storage '{.status.phase}')" Bound
eq "PVC data-kv-1 Bound" "$(jp pvc data-kv-1 -n sts-storage '{.status.phase}')" Bound
eq "mounted at /data" "$(jp sts kv -n sts-storage '{.spec.template.spec.containers[0].volumeMounts[?(@.name=="data")].mountPath}')" /data
result
