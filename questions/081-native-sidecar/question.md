---
title: Sidecar container
domain: Workloads & Scheduling
weight: 5
minutes: 6
namespaces: sidecar
---
# Q081 · Sidecar container

**Context:** `kubectl config use-context kind-cka`

Create a pod `app` in namespace `sidecar` with:

- a main container `web` (image `nginx:1.27`) writing its logs into a shared `emptyDir` volume mounted at `/var/log/nginx`
- a **native sidecar** container `log-shipper` (image `busybox:1.37`) that mounts the same volume and runs `tail -F /var/log/nginx/access.log`

"Native sidecar" means it's declared so that Kubernetes starts it before the main container and keeps it running for the pod's whole lifetime.
