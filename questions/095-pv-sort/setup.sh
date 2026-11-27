#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
rm -f "${ANS:?}/pvs.txt"
kubectl delete pv -l cka-q=095 --ignore-not-found
for spec in archive-jan:2Gi:archive archive-feb:512Mi:archive archive-mar:5Gi:archive archive-apr:1Gi:archive scratch-1:100Mi:scratch; do
  IFS=: read -r n s t <<<"$spec"
  apply <<YAML
apiVersion: v1
kind: PersistentVolume
metadata: {name: $n, labels: {tier: $t, cka-q: "095"}}
spec:
  capacity: {storage: $s}
  accessModes: [ReadWriteOnce]
  storageClassName: archive
  hostPath: {path: /mnt/$n}
YAML
done
setup_done
