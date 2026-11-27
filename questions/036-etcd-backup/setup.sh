#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
node $CP "rm -f /opt/backup/etcd-snapshot.db"
setup_done
