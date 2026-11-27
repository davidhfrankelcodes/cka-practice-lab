#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n jobs create job render --image=busybox:1.37 --dry-run=client -o yaml -- sh -c 'echo rendering frame; sleep 5' > "$ANS/job.yaml"
# add to the Job spec: completions, parallelism, backoffLimit, activeDeadlineSeconds
sed -i 's/^spec:$/spec:\n  completions: 4\n  parallelism: 2\n  backoffLimit: 3\n  activeDeadlineSeconds: 120/' "$ANS/job.yaml"
kubectl apply -f "$ANS/job.yaml"
kubectl -n jobs wait --for=condition=Complete job/render --timeout=180s
