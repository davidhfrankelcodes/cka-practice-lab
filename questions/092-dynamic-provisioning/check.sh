#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "cache-data is Bound" "$(jp pvc cache-data -n dyn '{.status.phase}')" Bound
eq "300Mi requested" "$(jp pvc cache-data -n dyn '{.spec.resources.requests.storage}')" 300Mi
pv=$(jp pvc cache-data -n dyn '{.spec.volumeName}')
ok "volume was provisioned dynamically" test -n "$(jp pv "${pv:-none}" '{.metadata.annotations.pv\.kubernetes\.io/provisioned-by}')"
eq "cache is available" "$(jp deploy cache -n dyn '{.status.availableReplicas}')" 1
eq "cache mounts the claim at /data" "$(jp deploy cache -n dyn '{.spec.template.spec.volumes[0].persistentVolumeClaim.claimName}:{.spec.template.spec.containers[0].volumeMounts[0].mountPath}')" cache-data:/data
result
