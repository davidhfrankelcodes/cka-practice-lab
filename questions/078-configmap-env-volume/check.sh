#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "env APP_MODE=staging in pod web" "$(in_pod cfgmap web 'echo $APP_MODE')" staging
eq "web serves the ConfigMap page" "$(in_pod cfgmap web 'cat /usr/share/nginx/html/index.html')" "Hello from staging"
ok "50x.html from the image still present" in_pod cfgmap web 'test -f /usr/share/nginx/html/50x.html'
eq "APP_MODE comes from the ConfigMap" "$(jp pod web -n cfgmap '{.spec.containers[0].env[?(@.name=="APP_MODE")].valueFrom.configMapKeyRef.name}')" web-config
result
