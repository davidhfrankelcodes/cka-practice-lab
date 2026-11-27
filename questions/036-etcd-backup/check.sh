#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
ok "/opt/backup/etcd-snapshot.db exists on cka-control-plane" node $CP "test -s /opt/backup/etcd-snapshot.db"
ok "snapshot is a valid etcd snapshot" node $CP "etcdutl snapshot status /opt/backup/etcd-snapshot.db -w json | grep -q revision"
result
