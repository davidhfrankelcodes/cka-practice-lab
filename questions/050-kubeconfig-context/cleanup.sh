#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl config delete-context ops-admin || true
