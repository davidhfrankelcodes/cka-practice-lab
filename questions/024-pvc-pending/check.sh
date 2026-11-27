#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
dsc=$(kubectl get sc -o jsonpath='{.items[?(@.metadata.annotations.storageclass\.kubernetes\.io/is-default-class=="true")].metadata.name}')
eq "PVC data is Bound" "$(jp pvc data -n pvc-fix '{.status.phase}')" Bound
eq "PVC data uses the default StorageClass" "$(jp pvc data -n pvc-fix '{.spec.storageClassName}')" "$dsc"
eq "PVC data requests 200Mi" "$(jp pvc data -n pvc-fix '{.spec.resources.requests.storage}')" 200Mi
eq "pod writer is Running" "$(jp pod writer -n pvc-fix '{.status.phase}')" Running
eq "writer mounts the claim at /data" "$(jp pod writer -n pvc-fix '{.spec.volumes[?(@.persistentVolumeClaim.claimName=="data")].name}:{.spec.containers[0].volumeMounts[0].mountPath}')" data:/data
result
