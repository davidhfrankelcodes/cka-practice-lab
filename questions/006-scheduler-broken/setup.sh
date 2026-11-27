#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
F=/etc/kubernetes/manifests/kube-scheduler.yaml
backup_node_file $CP $F
node $CP "sed -i 's#/etc/kubernetes/scheduler.conf#/etc/kubernetes/scheduler.cnf#' $F"
sleep 25
reset_ns sched
kubectl -n sched create deployment web --image=nginx:1.27 --replicas=2
setup_done
