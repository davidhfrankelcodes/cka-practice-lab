#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# Generate the Role imperatively: kubectl picks the right API group (deployments are in "apps", not core "").
kubectl -n ops create role deployer-role --dry-run=client -o yaml \
  --verb=get,list,watch,create,update,patch,delete --resource=deployments > "$ANS/role.yaml"
# Append the pod rules to the generated YAML:
cat >> "$ANS/role.yaml" <<'YAML'
- apiGroups: [""]
  resources: [pods]
  verbs: [get, list, watch]
- apiGroups: [""]
  resources: [pods/log]
  verbs: [get]
YAML
kubectl apply -f "$ANS/role.yaml"
kubectl -n ops create rolebinding deployer-rb --role=deployer-role --serviceaccount=ops:deployer
kubectl create clusterrole node-reader --verb=get,list,watch --resource=nodes
kubectl create clusterrolebinding deployer-node-reader --clusterrole=node-reader --serviceaccount=ops:deployer

# The trap: RBAC is additive (there are no deny rules). Look for other bindings to the same subject:
kubectl get rolebindings,clusterrolebindings -A -o wide | grep ops/deployer
# deployer-legacy grants ClusterRole/admin in ops -> remove it.
kubectl -n ops delete rolebinding deployer-legacy

# Verify:
kubectl auth can-i --list -n ops --as=system:serviceaccount:ops:deployer
