#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-control-plane
node $CP 'kubeadm certs check-expiration > /opt/certs-before.txt; cat /opt/certs-before.txt'
node $CP 'kubeadm certs renew apiserver'
# kubeadm says it: "You must restart the kube-apiserver ... so that it can use the new certificates."
# Static pods restart when the manifest leaves and returns to the manifests dir:
node $CP 'mv /etc/kubernetes/manifests/kube-apiserver.yaml /tmp/ && sleep 20 && mv /tmp/kube-apiserver.yaml /etc/kubernetes/manifests/'
api_up 120
