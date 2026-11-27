#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
want=$'ERROR db timeout code=503\nERROR cache miss storm code=429\nERROR auth failed user=svc-report'
eq "answers/017/errors.txt has exactly the app container's ERROR lines" "$(cat "$ANS/errors.txt" 2>/dev/null)" "$want"
result
