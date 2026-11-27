#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "node-exporter-cka-worker2 is Running" "$(jp pod node-exporter-cka-worker2 -n default '{.status.phase}')" Running
eq "owned by node cka-worker2 (static pod)" "$(jp pod node-exporter-cka-worker2 -n default '{.metadata.ownerReferences[0].kind}/{.metadata.ownerReferences[0].name}')" Node/cka-worker2
eq "image busybox:1.37" "$(jp pod node-exporter-cka-worker2 -n default '{.spec.containers[0].image}')" busybox:1.37
result
