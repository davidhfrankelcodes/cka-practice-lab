#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
J=(job render -n jobs)
eq "completions/parallelism 4/2" "$(jp "${J[@]}" '{.spec.completions}/{.spec.parallelism}')" 4/2
eq "backoffLimit 3" "$(jp "${J[@]}" '{.spec.backoffLimit}')" 3
eq "activeDeadlineSeconds 120" "$(jp "${J[@]}" '{.spec.activeDeadlineSeconds}')" 120
eq "4 succeeded" "$(jp "${J[@]}" '{.status.succeeded}')" 4
result
