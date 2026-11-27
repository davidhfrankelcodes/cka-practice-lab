#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n cm get deploy,rs,pods       -> deployment exists, no ReplicaSet: the controller-manager isn't working
# kubectl -n kube-system get pods        -> kube-controller-manager-cka-control-plane ErrImagePull / ImagePullBackOff
# kubectl -n kube-system describe pod kube-controller-manager-cka-control-plane  -> image "kube-controller-manger" (typo)
# ssh cka-control-plane; fix /etc/kubernetes/manifests/kube-controller-manager.yaml
node $CP "sed -i 's#kube-controller-manger:#kube-controller-manager:#' /etc/kubernetes/manifests/kube-controller-manager.yaml"
kubectl -n cm rollout status deploy/api --timeout=240s
