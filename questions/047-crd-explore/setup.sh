#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"; setup_begin
rm -f "$ANS/crds.txt" "$ANS/subject.txt"
for kind in Certificate:certificates Issuer:issuers ClusterIssuer:clusterissuers Other:others; do
  k=${kind%%:*}; p=${kind##*:}; g=cert.example.io; [[ $k == Other ]] && g=other.example.io
  apply <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: $p.$g}
spec:
  group: $g
  scope: Namespaced
  names: {plural: $p, singular: ${p%s}, kind: $k}
  versions:
  - name: v1
    served: true
    storage: true
    schema:
      openAPIV3Schema:
        type: object
        properties:
          spec:
            type: object
            properties:
              subject:
                type: object
                description: "Full X509 name specification for the certificate. CKA-MARKER-7731."
                properties:
                  organizations: {type: array, items: {type: string}, description: "Organizations to be used on the Certificate."}
YAML
done
setup_done
