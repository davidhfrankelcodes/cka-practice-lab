#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
full=$(jp pod probe-target -n cri '{.status.containerStatuses[?(@.name=="app")].containerID}'); full=${full#containerd://}
got=$(filetrim "$ANS/container-id.txt")
ok "container-id.txt has the app container's ID (at least 12 chars)" test -n "$got" -a "${#got}" -ge 12 -a "${full#"$got"}" != "$full"
ver=$(jp node $W1 '{.status.nodeInfo.containerRuntimeVersion}')
ok "runtime.txt has the runtime name and version" bash -c "grep -qi containerd '$ANS/runtime.txt' && grep -q '${ver#containerd://}' '$ANS/runtime.txt'"
result
