#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
kubectl delete csr jane --ignore-not-found
