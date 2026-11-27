#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
helm -n helm-shop history shop            # revision 2 is the broken upgrade
helm -n helm-shop rollback shop 1
kubectl -n helm-shop rollout status deploy shop-shopchart --timeout=120s
