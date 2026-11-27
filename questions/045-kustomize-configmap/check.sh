#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
cm=$(jp deploy dev-greeter -n kust-dev '{.spec.template.spec.containers[0].envFrom[0].configMapRef.name}')
ok "Deployment dev-greeter references a generated dev-app-config-<hash>" bash -c "[[ '$cm' == dev-app-config-* ]]"
eq "ConfigMap has COLOR=blue" "$(jp cm "${cm:-none}" -n kust-dev '{.data.COLOR}')" blue
eq "dev-greeter is available" "$(jp deploy dev-greeter -n kust-dev '{.status.availableReplicas}')" 1
ok "pod logs show the settings" bash -c "kubectl -n kust-dev logs deploy/dev-greeter | grep -q 'hello-cka in blue'"
result
