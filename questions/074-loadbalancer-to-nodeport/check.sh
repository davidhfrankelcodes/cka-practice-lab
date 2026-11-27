#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "type NodePort" "$(jp svc public -n lb '{.spec.type}')" NodePort
eq "port 80 / nodePort 31080" "$(jp svc public -n lb '{.spec.ports[0].port}/{.spec.ports[0].nodePort}')" 80/31080
nip=$(jp node $W1 '{.status.addresses[?(@.type=="InternalIP")].address}')
ok "reachable on cka-worker:31080" reaches lb client "http://$nip:31080" nginx
result
