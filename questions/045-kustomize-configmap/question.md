---
title: Kustomize: generated ConfigMap
domain: Cluster Architecture
weight: 6
minutes: 7
namespaces: kust-dev
---
# Q045 · Kustomize: generated ConfigMap

**Context:** `kubectl config use-context kind-cka`

The app in `answers/045/app` reads its settings from a ConfigMap named `app-config`, which isn't part of the kustomization yet. The settings are in `answers/045/app/app.env`.

Edit `answers/045/app/kustomization.yaml` so that it:
- generates the ConfigMap `app-config` from `app.env` (as environment-style key/value pairs)
- prefixes all resource names with `dev-`
- deploys into namespace `kust-dev`

Apply it with kubectl. The Deployment's pods must be running with the settings from `app.env`.
