#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
helm show values "$ANS/webchart" | grep -n -A2 '^service:'
helm template preview "$ANS/webchart" --set service.type=NodePort > "$ANS/preview.yaml"
