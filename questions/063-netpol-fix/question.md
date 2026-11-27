---
title: NetworkPolicy: fix a broken policy
domain: Services & Networking
weight: 4
minutes: 5
namespaces: orders
---
# Q063 · NetworkPolicy: fix a broken policy

**Context:** `kubectl config use-context kind-cka`

In namespace `orders`, all ingress is denied by default. A NetworkPolicy `allow-web` is supposed to let pod `web` (`app=web`) reach the `orders` pods (`app=orders`), but `web` still can't connect to `http://orders`.

Fix the **existing** `allow-web` policy. Pod `scanner` must remain blocked. Don't change the pods, the Service, or `default-deny`.
