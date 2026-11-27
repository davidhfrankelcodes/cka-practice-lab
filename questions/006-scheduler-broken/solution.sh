#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n sched describe pod -l app=web   -> no events at all: nothing is even trying to schedule them
# kubectl -n kube-system get pods            -> kube-scheduler-cka-control-plane CrashLoopBackOff
# kubectl -n kube-system logs kube-scheduler-cka-control-plane  -> "stat /etc/kubernetes/scheduler.cnf: no such file"
# ssh cka-control-plane; fix the static pod manifest (two places: the flag and the volume path):
node $CP "sed -i 's#/etc/kubernetes/scheduler.cnf#/etc/kubernetes/scheduler.conf#g' /etc/kubernetes/manifests/kube-scheduler.yaml"
kubectl -n sched rollout status deploy/web --timeout=180s
