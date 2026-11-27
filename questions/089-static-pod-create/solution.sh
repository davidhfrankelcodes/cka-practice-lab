#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# Generate the manifest anywhere, then put it in the kubelet's staticPodPath on the node.
kubectl run node-exporter --image=busybox:1.37 --dry-run=client -o yaml -- sleep infinity > "$ANS/node-exporter.yaml"
# ssh cka-worker2; grep staticPodPath /var/lib/kubelet/config.yaml   -> /etc/kubernetes/manifests
node $W2 "cat > /etc/kubernetes/manifests/node-exporter.yaml" < "$ANS/node-exporter.yaml"
for _ in $(seq 30); do kubectl get pod node-exporter-cka-worker2 >/dev/null 2>&1 && break; sleep 3; done
kubectl wait --for=condition=Ready pod/node-exporter-cka-worker2 --timeout=120s
