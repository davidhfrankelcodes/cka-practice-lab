#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
v=$(jp pod app -n projected '{.spec.containers[0].volumeMounts[?(@.mountPath=="/etc/app")].name}')
eq "/etc/app is a single projected volume" "$(jp pod app -n projected "{.spec.volumes[?(@.name==\"${v:-none}\")].projected.sources[*]}" | grep -o '"configMap"\|"secret"\|"downwardAPI"' | sort | tr '\n' ' ')" '"configMap" "downwardAPI" "secret" ' 
eq "app.properties" "$(in_pod projected app 'cat /etc/app/app.properties')" threads=4
eq "api-key" "$(in_pod projected app 'cat /etc/app/api-key')" k-123-cka
ok "labels file has tier=backend" bash -c "kubectl -n projected exec app -- cat /etc/app/labels | grep -q 'tier=\"backend\"'"
result
