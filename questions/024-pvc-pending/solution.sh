#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n pvc-fix describe pvc data   -> storageclass.storage.k8s.io "fast-ssd" not found
# kubectl get sc                         -> "standard (default)"
# storageClassName is immutable, so the PVC must be recreated (and the pod with it).
kubectl -n pvc-fix get pod writer -o yaml > "$ANS/writer.yaml"
kubectl -n pvc-fix get pvc data -o yaml > "$ANS/data.yaml"
kubectl -n pvc-fix delete pod writer --force --grace-period=0
kubectl -n pvc-fix delete pvc data
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: data, namespace: pvc-fix}
spec:
  storageClassName: standard
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 200Mi}}
YAML
# Recreate the pod from the saved YAML (status and server-set fields are ignored on create):
grep -v -E '^\s+(uid|resourceVersion|creationTimestamp):' "$ANS/writer.yaml" | kubectl apply -f -
kubectl -n pvc-fix wait --for=condition=Ready pod/writer --timeout=180s
