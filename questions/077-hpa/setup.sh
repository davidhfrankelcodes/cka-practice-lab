#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns hpa
kubectl -n hpa create deployment php --image=nginx:1.27
kubectl -n hpa set resources deploy php --requests=cpu=100m
setup_done
