#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns affinity
kubectl label node $W1 accelerator=gpu-a zone=west --overwrite
kubectl label node $W2 accelerator- zone=east --overwrite
setup_done
