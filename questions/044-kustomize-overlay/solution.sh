#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
mkdir -p "$ANS/overlays/prod"
cat > "$ANS/overlays/prod/kustomization.yaml" <<'YAML'
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
namespace: kust-prod
resources:
  - ../../base
replicas:
  - name: web
    count: 3
images:
  - name: nginx
    newTag: "1.28"
labels:
  - pairs: {env: prod}
YAML
kubectl kustomize "$ANS/overlays/prod"        # review first
kubectl create namespace kust-prod
kubectl apply -k "$ANS/overlays/prod"
kubectl -n kust-prod rollout status deploy web --timeout=180s
