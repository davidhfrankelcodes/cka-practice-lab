#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-control-plane
#   crictl ps -a | grep -E 'etcd|apiserver'     -> both exiting
#   crictl logs <apiserver id>                  -> can't connect to 127.0.0.1:2379: points at etcd
#   crictl logs <etcd id>                       -> "open /etc/kubernetes/pki/etcd/server.cert: no such file or directory"
#   ls /etc/kubernetes/pki/etcd/                -> server.crt
node $CP "sed -i 's#/etc/kubernetes/pki/etcd/server.cert#/etc/kubernetes/pki/etcd/server.crt#' /etc/kubernetes/manifests/etcd.yaml"
api_up 90
