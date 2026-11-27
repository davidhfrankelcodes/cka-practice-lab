#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
pv=$(kubectl -n reclaim get pvc important -o jsonpath='{.spec.volumeName}')
kubectl patch pv "$pv" -p '{"spec":{"persistentVolumeReclaimPolicy":"Retain"}}'
kubectl -n reclaim delete pod user --force --grace-period=0
kubectl -n reclaim delete pvc important
sleep 5; kubectl get pv "$pv"       # STATUS Released: kept, but not reusable until its claimRef is cleared
