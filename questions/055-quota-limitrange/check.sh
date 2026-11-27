#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "quota pods" "$(jp quota team-a-quota -n team-a '{.spec.hard.pods}')" 5
eq "quota requests.cpu" "$(jp quota team-a-quota -n team-a '{.spec.hard.requests\.cpu}')" 1
eq "quota requests.memory" "$(jp quota team-a-quota -n team-a '{.spec.hard.requests\.memory}')" 1Gi
eq "quota limits.cpu" "$(jp quota team-a-quota -n team-a '{.spec.hard.limits\.cpu}')" 2
eq "quota limits.memory" "$(jp quota team-a-quota -n team-a '{.spec.hard.limits\.memory}')" 2Gi
eq "pod probe got default requests" "$(jp pod probe -n team-a '{.spec.containers[0].resources.requests.cpu}/{.spec.containers[0].resources.requests.memory}')" 100m/128Mi
eq "pod probe got default limits" "$(jp pod probe -n team-a '{.spec.containers[0].resources.limits.cpu}/{.spec.containers[0].resources.limits.memory}')" 200m/256Mi
eq "pod probe is Running" "$(jp pod probe -n team-a '{.status.phase}')" Running
result
