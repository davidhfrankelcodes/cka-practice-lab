#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "local-retain: provisioner/reclaim/binding" "$(jp sc local-retain '{.provisioner} {.reclaimPolicy} {.volumeBindingMode}')" "rancher.io/local-path Retain WaitForFirstConsumer"
eq "local-retain is the only default" "$(kubectl get sc -o jsonpath='{range .items[?(@.metadata.annotations.storageclass\.kubernetes\.io/is-default-class=="true")]}{.metadata.name}{" "}{end}')" "local-retain "
eq "PVC proof bound via local-retain" "$(jp pvc proof -n sc-test '{.status.phase}/{.spec.storageClassName}')" Bound/local-retain
eq "pod proof Running" "$(jp pod proof -n sc-test '{.status.phase}')" Running
result
