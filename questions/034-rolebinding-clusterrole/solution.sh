#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# A RoleBinding can reference a ClusterRole; the permissions then apply only in the binding's namespace.
kubectl -n qa create rolebinding bob-view --clusterrole=view --user=bob
