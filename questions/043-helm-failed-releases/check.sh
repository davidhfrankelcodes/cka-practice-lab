#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "failed.txt lists the failed releases" "$(sort "$ANS/failed.txt" 2>/dev/null | tr -d ' ' | grep -v '^$' | tr '\n' ' ')" "billing old-dashboard "
not "billing is uninstalled" bash -c "helm -n helm-x status billing"
not "old-dashboard is uninstalled" bash -c "helm -n helm-y status old-dashboard"
ok "metrics-ui still installed" helm -n helm-x status metrics-ui
ok "search still installed" helm -n helm-y status search
result
