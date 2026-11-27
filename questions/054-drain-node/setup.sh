#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
kubectl uncordon $W2
reset_ns drain
kubectl -n drain create deployment web --image=nginx:1.27 --replicas=3
kubectl -n drain run scratch --image=busybox:1.37 --overrides='{"spec":{"nodeName":"cka-worker2","containers":[{"name":"scratch","image":"busybox:1.37","command":["sleep","infinity"],"volumeMounts":[{"name":"tmp","mountPath":"/tmp"}]}],"volumes":[{"name":"tmp","emptyDir":{}}]}}'
wait_deploy drain web
setup_done
