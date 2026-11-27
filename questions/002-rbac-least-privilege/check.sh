#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
SA=system:serviceaccount:ops:deployer
want() { local exp=$1; shift; eq "can-i $* = $exp" "$(can "$@" --as=$SA)" "$exp"; }
ok "Role ops/deployer-role exists" kubectl -n ops get role deployer-role
eq "RoleBinding ops/deployer-rb binds deployer-role to ops/deployer" \
  "$(jp rolebinding deployer-rb -n ops '{.roleRef.kind}/{.roleRef.name} {.subjects[*].kind}:{.subjects[*].namespace}/{.subjects[*].name}')" \
  "Role/deployer-role ServiceAccount:ops/deployer"
ok "ClusterRole node-reader exists" kubectl get clusterrole node-reader
eq "ClusterRoleBinding deployer-node-reader binds node-reader to ops/deployer" \
  "$(jp clusterrolebinding deployer-node-reader '{.roleRef.name} {.subjects[*].namespace}/{.subjects[*].name}')" "node-reader ops/deployer"
for v in get list watch create update patch delete; do want yes $v deployments.apps -n ops; done
for v in get list watch; do want yes $v pods -n ops; done
want yes get pods/log -n ops
want yes list nodes
want no delete pods -n ops
want no get secrets -n ops
want no create services -n ops
want no create deployments.apps -n default
want no delete nodes
result
