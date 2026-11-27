#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-control-plane
node $CP 'etcdutl snapshot restore /opt/backup/etcd-pre-change.db --data-dir /var/lib/etcd-restore'
# Point the etcd-data hostPath volume at the restored directory (leave --data-dir and mountPath alone):
node $CP "sed -i -E 's#^(\s+)path: /var/lib/etcd\$#\1path: /var/lib/etcd-restore#' /etc/kubernetes/manifests/etcd.yaml"
# The kubelet recreates etcd. Restart the other control-plane components so they drop state cached from the old data:
sleep 20
node $CP 'for c in kube-apiserver kube-controller-manager kube-scheduler; do crictl ps --name "$c" -q | xargs -r crictl stop; done'
api_up 120
kubectl -n restore-me get cm marker
