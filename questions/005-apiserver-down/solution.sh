#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-control-plane
#   crictl ps -a | grep apiserver              -> exited, restarting
#   crictl logs <id>  (or /var/log/pods/kube-system_kube-apiserver-*/kube-apiserver/*.log)
#                                               -> "dial tcp 127.0.0.1:2399: connect: connection refused"
#   grep listen-client /etc/kubernetes/manifests/etcd.yaml   -> etcd listens on 2379
# The kubelet runs the API server as a static pod; fixing the manifest restarts it.
node $CP "sed -i 's#--etcd-servers=https://127.0.0.1:2399#--etcd-servers=https://127.0.0.1:2379#' /etc/kubernetes/manifests/kube-apiserver.yaml"
api_up 60
