#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "log-shipper is an init container with restartPolicy Always" "$(jp pod app -n sidecar '{.spec.initContainers[?(@.name=="log-shipper")].restartPolicy}')" Always
eq "pod app is Ready" "$(jp pod app -n sidecar '{.status.conditions[?(@.type=="Ready")].status}')" True
ip=$(jp pod app -n sidecar '{.status.podIP}')
fetch sidecar client "http://${ip:-none}/cka-sidecar-check" >/dev/null 2>&1; sleep 2
ok "log-shipper sees nginx's access log" bash -c "kubectl -n sidecar logs app -c log-shipper | grep -q cka-sidecar-check"
result
