#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
reset_ns sidecar
client_pod sidecar client
setup_done
