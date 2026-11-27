#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "answers/018/top-pod.txt names the busiest app=batch pod" "$(filetrim "$ANS/top-pod.txt")" "$(cat "$CKA_ROOT/.cka/018-answer" 2>/dev/null)"
result
