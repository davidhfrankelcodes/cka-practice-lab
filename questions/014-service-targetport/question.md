---
title: Service routes to the wrong port
domain: Troubleshooting
weight: 5
minutes: 5
namespaces: svc-port
---
# Q014 · Service routes to the wrong port

**Context:** `kubectl config use-context kind-cka`

In namespace `svc-port`, the Service `shop` should expose the `shop` Deployment's web server on port `8080`. From pod `client`, `http://shop:8080` doesn't work.

Fix it so `http://shop:8080` returns the web page. Clients must keep using port `8080`.
