#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
cat > "$ANS/app/kustomization.yaml" <<'YAML'
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
namespace: kust-dev
namePrefix: dev-
resources:
  - deployment.yaml
configMapGenerator:
  - name: app-config
    envs: [app.env]
YAML
# Kustomize rewrites the Deployment's reference to the generated name (dev-app-config-<hash>).
kubectl kustomize "$ANS/app"
kubectl create namespace kust-dev
kubectl apply -k "$ANS/app"
kubectl -n kust-dev rollout status deploy dev-greeter --timeout=120s
