#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ip=$(kubectl -n legacy-ep get pod legacy-vm -o jsonpath='{.status.podIP}')
kubectl apply -f - <<YAML
apiVersion: v1
kind: Service
metadata:
  name: legacy-backend
  namespace: legacy-ep
spec:
  ports:
  - name: http
    port: 80
    targetPort: 80
---
apiVersion: discovery.k8s.io/v1
kind: EndpointSlice
metadata:
  name: legacy-backend-1
  namespace: legacy-ep
  labels:
    kubernetes.io/service-name: legacy-backend   # this label links the slice to the Service
addressType: IPv4
ports:
- name: http          # must match the Service port name
  port: 80
endpoints:
- addresses: ["$ip"]
YAML
kubectl -n legacy-ep exec client -- wget -qO- -T 3 http://legacy-backend | head -4
