#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns logs
rm -f "$ANS/errors.txt"
apply <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: log-gen, namespace: logs}
spec:
  containers:
  - name: app
    image: busybox:1.37
    command: ["sh","-c","for l in 'INFO start' 'ERROR db timeout code=503' 'INFO retry' 'WARN slow query' 'ERROR cache miss storm code=429' 'INFO ok' 'ERROR auth failed user=svc-report'; do echo \"$l\"; done; exec sleep infinity"]
  - name: sidecar
    image: busybox:1.37
    command: ["sh","-c","echo 'INFO shipping logs'; echo 'ERROR sidecar disk full'; exec sleep infinity"]
YAML
wait_ready pod/log-gen -n logs
setup_done
