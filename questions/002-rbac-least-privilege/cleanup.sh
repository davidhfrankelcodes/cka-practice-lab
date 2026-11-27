#!/usr/bin/env bash
kubectl delete clusterrole node-reader --ignore-not-found
kubectl delete clusterrolebinding deployer-node-reader --ignore-not-found
