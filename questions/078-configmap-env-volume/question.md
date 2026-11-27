---
title: ConfigMap as env var and file
domain: Workloads & Scheduling
weight: 5
minutes: 6
namespaces: cfgmap
---
# Q078 · ConfigMap as env var and file

**Context:** `kubectl config use-context kind-cka`

In namespace `cfgmap`:

1. Create a ConfigMap `web-config` with key `APP_MODE` = `staging` and key `index.html` containing the text `Hello from staging`.
2. Create a pod `web` (image `nginx:1.27`) that
   - has an environment variable `APP_MODE` taken from the ConfigMap key `APP_MODE`
   - serves the ConfigMap's `index.html` as `/usr/share/nginx/html/index.html`, **without hiding the other files** in that directory
