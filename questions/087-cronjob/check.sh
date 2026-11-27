#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
C=(cronjob cleanup -n cron)
eq "schedule */15 * * * *" "$(jp "${C[@]}" '{.spec.schedule}')" "*/15 * * * *"
eq "concurrencyPolicy Forbid" "$(jp "${C[@]}" '{.spec.concurrencyPolicy}')" Forbid
eq "history limits 2/1" "$(jp "${C[@]}" '{.spec.successfulJobsHistoryLimit}/{.spec.failedJobsHistoryLimit}')" 2/1
eq "cleanup-manual was created from the CronJob" "$(jp job cleanup-manual -n cron '{.metadata.annotations.cronjob\.kubernetes\.io/instantiate}')" manual
eq "cleanup-manual completed" "$(jp job cleanup-manual -n cron '{.status.succeeded}')" 1
result
