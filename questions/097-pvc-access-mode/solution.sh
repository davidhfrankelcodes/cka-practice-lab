#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl get pv shared-pv            -> ACCESS MODES RWO
# kubectl -n access get pvc shared-claim -o yaml   -> requests ReadWriteMany: a PV must offer every requested mode
# accessModes on a PVC are immutable -> recreate the claim (and the pod using it).
kubectl -n access delete pod reader --force --grace-period=0
kubectl -n access delete pvc shared-claim
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: shared-claim, namespace: access}
spec:
  storageClassName: manual
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 1Gi}}
---
apiVersion: v1
kind: Pod
metadata: {name: reader, namespace: access}
spec:
  containers:
  - {name: reader, image: "busybox:1.37", command: ["sleep", "infinity"], volumeMounts: [{name: v, mountPath: /data}]}
  volumes:
  - {name: v, persistentVolumeClaim: {claimName: shared-claim}}
YAML
kubectl -n access wait --for=condition=Ready pod/reader --timeout=120s
