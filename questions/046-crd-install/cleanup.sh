#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete crd backups.stable.example.com --ignore-not-found --wait=false
