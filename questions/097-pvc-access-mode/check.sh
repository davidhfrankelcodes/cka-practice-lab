#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "shared-claim bound to shared-pv" "$(jp pvc shared-claim -n access '{.status.phase}/{.spec.volumeName}')" Bound/shared-pv
eq "shared-pv unchanged (RWO, 1Gi, manual)" "$(jp pv shared-pv '{.spec.accessModes[*]} {.spec.capacity.storage} {.spec.storageClassName}')" "ReadWriteOnce 1Gi manual"
eq "reader Running" "$(jp pod reader -n access '{.status.phase}')" Running
result
