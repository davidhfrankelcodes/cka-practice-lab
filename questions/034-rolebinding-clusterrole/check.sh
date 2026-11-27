#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "bob can list pods in qa" "$(can list pods -n qa --as=bob)" yes
eq "bob can't create pods in qa" "$(can create pods -n qa --as=bob)" no
eq "bob can't list pods in default" "$(can list pods -n default --as=bob)" no
eq "bob-view references ClusterRole view" "$(jp rolebinding bob-view -n qa '{.roleRef.kind}/{.roleRef.name}')" ClusterRole/view
result
