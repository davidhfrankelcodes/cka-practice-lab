#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "pvs.txt in capacity order" "$(grep -v '^\s*$' "$ANS/pvs.txt" 2>/dev/null | tr -d ' ' | tr '\n' ' ')" "archive-feb archive-apr archive-jan archive-mar "
result
