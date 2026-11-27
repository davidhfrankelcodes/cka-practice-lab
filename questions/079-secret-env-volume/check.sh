#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "DB_USER" "$(in_pod secrets app 'echo $DB_USER')" admin
eq "DB_PASSWORD" "$(in_pod secrets app 'echo $DB_PASSWORD')" S3cr3t-pa55
eq "/etc/creds/password" "$(in_pod secrets app 'cat /etc/creds/password')" S3cr3t-pa55
eq "mounted read-only" "$(jp pod app -n secrets '{.spec.containers[0].volumeMounts[?(@.mountPath=="/etc/creds")].readOnly}')" true
result
