#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
p='{.spec.ports[?(@.name=='
eq "port http 80 -> targetPort http" "$(jp svc app -n multiport "${p}\"http\")].port}->${p}\"http\")].targetPort}")" 80-\>http
eq "port metrics 9113 -> targetPort metrics" "$(jp svc app -n multiport "${p}\"metrics\")].port}->${p}\"metrics\")].targetPort}")" 9113-\>metrics
ok "http://app serves the web page" reaches multiport client http://app nginx
ok "http://app:9113/metrics serves metrics" reaches multiport client http://app:9113/metrics requests_total
result
