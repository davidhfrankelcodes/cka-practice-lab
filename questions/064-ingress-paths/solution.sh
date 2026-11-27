#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl -n ing create ingress shop --class=nginx \
  --rule="shop.example.com/cart*=cart:80" \
  --rule="shop.example.com/checkout*=checkout:80"
# A trailing * in --rule means pathType Prefix (without it: Exact).
kubectl -n ing get ingress shop -o yaml
