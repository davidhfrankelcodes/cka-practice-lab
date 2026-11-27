#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
H=(hpa php -n hpa)
eq "targets Deployment php" "$(jp "${H[@]}" '{.spec.scaleTargetRef.kind}/{.spec.scaleTargetRef.name}')" Deployment/php
eq "min 2 / max 6" "$(jp "${H[@]}" '{.spec.minReplicas}/{.spec.maxReplicas}')" 2/6
eq "CPU utilisation target 60%" "$(jp "${H[@]}" '{.spec.metrics[?(@.resource.name=="cpu")].resource.target.averageUtilization}')" 60
eq "scale-down stabilisation 120s" "$(jp "${H[@]}" '{.spec.behavior.scaleDown.stabilizationWindowSeconds}')" 120
result
