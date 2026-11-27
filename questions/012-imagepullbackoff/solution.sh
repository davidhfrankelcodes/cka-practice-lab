#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
# kubectl -n frontend get pods                 -> ErrImagePull / ImagePullBackOff
# kubectl -n frontend describe pod -l app=frontend  -> pull access denied for "ngnix" (typo)
kubectl -n frontend set image deploy/frontend ngnix=nginx:1.27    # container is named after the image
kubectl -n frontend rollout status deploy/frontend --timeout=120s
