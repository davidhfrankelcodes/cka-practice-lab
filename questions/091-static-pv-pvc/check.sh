#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "pv-logs: 500Mi RWO Retain manual hostPath /mnt/logs" "$(jp pv pv-logs '{.spec.capacity.storage} {.spec.accessModes[0]} {.spec.persistentVolumeReclaimPolicy} {.spec.storageClassName} {.spec.hostPath.path}')" "500Mi ReadWriteOnce Retain manual /mnt/logs"
eq "logs-claim bound to pv-logs" "$(jp pvc logs-claim -n storage-static '{.status.phase}/{.spec.volumeName}')" Bound/pv-logs
eq "logger is Running" "$(jp pod logger -n storage-static '{.status.phase}')" Running
ok "logger wrote to the volume" in_pod storage-static logger 'test -s /var/log/app/start.log'
result
