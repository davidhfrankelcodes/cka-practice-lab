---
title: Logs from a multi-container pod
domain: Troubleshooting
weight: 4
minutes: 4
namespaces: logs
---
# Q017 · Logs from a multi-container pod

**Context:** `kubectl config use-context kind-cka`

Pod `log-gen` in namespace `logs` has two containers.

Write every log line that contains `ERROR` from the **`app` container only** to `answers/017/errors.txt` (one line per log line, in order, nothing else).
