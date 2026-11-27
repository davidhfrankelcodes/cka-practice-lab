#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
F=/etc/kubernetes/manifests/kube-controller-manager.yaml
backup_node_file $CP $F
node $CP "sed -i 's#image: registry.k8s.io/kube-controller-manager:#image: registry.k8s.io/kube-controller-manger:#' $F"
sleep 25
reset_ns cm
kubectl -n cm create deployment api --image=nginx:1.27 --replicas=2
setup_done
