#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "kube-scheduler is Ready" "$(jp pod kube-scheduler-cka-control-plane -n kube-system '{.status.conditions[?(@.type=="Ready")].status}')" True
ok "scheduler manifest uses /etc/kubernetes/scheduler.conf" node $CP "grep -q -- '--kubeconfig=/etc/kubernetes/scheduler.conf' /etc/kubernetes/manifests/kube-scheduler.yaml"
eq "deployment web has 2 ready replicas" "$(jp deploy web -n sched '{.status.readyReplicas}')" 2
eq "deployment web still has 2 replicas configured" "$(jp deploy web -n sched '{.spec.replicas}')" 2
result
