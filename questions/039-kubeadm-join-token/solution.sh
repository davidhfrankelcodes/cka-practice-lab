#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# ssh cka-control-plane, then:  kubeadm token create --ttl 2h --print-join-command
node $CP 'kubeadm token create --ttl 2h --print-join-command' > "$ANS/join.sh"
cat "$ANS/join.sh"
