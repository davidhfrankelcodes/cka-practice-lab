#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns helm-shop
rm -rf "$ANS/shopchart"; helm create "$ANS/shopchart" >/dev/null
helm install shop "$ANS/shopchart" -n helm-shop --set image.tag=1.27 --wait --timeout 3m
helm upgrade shop "$ANS/shopchart" -n helm-shop --set image.tag=1.27-rc0
setup_done
