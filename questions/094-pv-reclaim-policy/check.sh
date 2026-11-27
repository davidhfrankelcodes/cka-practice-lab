#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
pv=$(cat "$CKA_ROOT/.cka/094-pv" 2>/dev/null)
eq "PV reclaim policy Retain" "$(jp pv "${pv:-none}" '{.spec.persistentVolumeReclaimPolicy}')" Retain
not "PVC important deleted" kubectl -n reclaim get pvc important
eq "PV still exists and is Released" "$(jp pv "${pv:-none}" '{.status.phase}')" Released
result
