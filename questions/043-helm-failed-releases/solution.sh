#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
helm list -A --failed
helm list -A --failed -q > "$ANS/failed.txt"
helm list -A --failed | awk 'NR>1 {print $1, $2}' | while read -r name ns; do helm -n "$ns" uninstall "$name"; done
