#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
pv=$(cat "$CKA_ROOT/.cka/094-pv" 2>/dev/null); [[ -n $pv ]] && kubectl delete pv "$pv" --ignore-not-found --wait=false
true
