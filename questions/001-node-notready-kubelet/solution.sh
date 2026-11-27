#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# Diagnose (ssh cka-worker2):
#   systemctl status kubelet     -> "status=203/EXEC": systemd couldn't execute the binary
#   systemctl cat kubelet        -> the drop-in 10-kubeadm.conf overrides ExecStart with /usr/local/bin/kubelet
#   which kubelet                -> /usr/bin/kubelet
# Fix the drop-in, reload systemd, restart:
node $W2 "sed -i 's#^ExecStart=/usr/local/bin/kubelet #ExecStart=/usr/bin/kubelet #' /etc/systemd/system/kubelet.service.d/10-kubeadm.conf
          systemctl daemon-reload && systemctl enable --now kubelet && systemctl restart kubelet"
kubectl wait --for=condition=Ready node/cka-worker2 --timeout=120s

# Pin the pod with nodeName (bypasses the scheduler) or a nodeSelector on kubernetes.io/hostname:
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: q1-pod
spec:
  nodeName: cka-worker2
  containers:
  - name: q1-pod
    image: nginx:1.27
YAML
