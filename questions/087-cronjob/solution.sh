#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n cron create cronjob cleanup --image=busybox:1.37 --schedule='*/15 * * * *' -- sh -c 'echo cleaning up'
kubectl -n cron patch cronjob cleanup -p '{"spec":{"concurrencyPolicy":"Forbid","successfulJobsHistoryLimit":2,"failedJobsHistoryLimit":1}}'
kubectl -n cron create job cleanup-manual --from=cronjob/cleanup
kubectl -n cron wait --for=condition=Complete job/cleanup-manual --timeout=120s
