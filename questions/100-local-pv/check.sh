#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "StorageClass: no-provisioner, WaitForFirstConsumer" "$(jp sc local-storage '{.provisioner} {.volumeBindingMode}')" "kubernetes.io/no-provisioner WaitForFirstConsumer"
eq "PV fast-local is local /mnt/fast-disk" "$(jp pv fast-local '{.spec.local.path}')" /mnt/fast-disk
eq "PV restricted to cka-worker2" "$(jp pv fast-local '{.spec.nodeAffinity.required.nodeSelectorTerms[0].matchExpressions[0].values[0]}')" $W2
eq "fast-claim bound to fast-local" "$(jp pvc fast-claim -n local-pv '{.status.phase}/{.spec.volumeName}')" Bound/fast-local
eq "db Running on cka-worker2" "$(jp pod db -n local-pv '{.status.phase}/{.spec.nodeName}')" "Running/$W2"
eq "db has no nodeSelector/nodeName pinning" "$(jp pod db -n local-pv '{.spec.nodeSelector}{.spec.affinity}')" ""
result
