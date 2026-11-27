#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubeadm stores the ClusterConfiguration it used in a ConfigMap:
kubectl -n kube-system get cm kubeadm-config -o yaml
cfg=$(kubectl -n kube-system get cm kubeadm-config -o jsonpath='{.data.ClusterConfiguration}')
for k in serviceSubnet podSubnet kubernetesVersion controlPlaneEndpoint; do
  awk -v k="$k" '$1==k":" {print $2}' <<<"$cfg"
done > "$ANS/cluster.txt"
cat "$ANS/cluster.txt"
