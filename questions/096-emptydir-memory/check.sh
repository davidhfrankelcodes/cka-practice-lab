#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
eq "volume work: emptyDir Memory 64Mi" "$(jp pod pipeline -n shared '{.spec.volumes[?(@.name=="work")].emptyDir.medium}/{.spec.volumes[?(@.name=="work")].emptyDir.sizeLimit}')" Memory/64Mi
eq "both containers mount /work" "$(jp pod pipeline -n shared '{.spec.containers[*].volumeMounts[?(@.name=="work")].mountPath}')" "/work /work"
eq "pod Ready" "$(jp pod pipeline -n shared '{.status.conditions[?(@.type=="Ready")].status}')" True
ok "consumer sees producer's output" bash -c "sleep 6; kubectl -n shared logs pipeline -c consumer | grep -q ."
result
