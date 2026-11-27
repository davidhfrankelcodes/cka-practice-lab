#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns reclaim
apply <<'YAML'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: important, namespace: reclaim}
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 100Mi}}
---
apiVersion: v1
kind: Pod
metadata: {name: user, namespace: reclaim}
spec:
  containers:
  - {name: user, image: "busybox:1.37", command: ["sh","-c","echo precious > /data/file; sleep infinity"], volumeMounts: [{name: v, mountPath: /data}]}
  volumes:
  - {name: v, persistentVolumeClaim: {claimName: important}}
YAML
wait_ready pod/user -n reclaim
jp pvc important -n reclaim '{.spec.volumeName}' > "$CKA_ROOT/.cka/094-pv"
setup_done
