---
title: New user with a client certificate
domain: Cluster Architecture
weight: 8
minutes: 12
namespaces: dev
---
# Q033 · New user with a client certificate

**Context:** `kubectl config use-context kind-cka`

A new developer, `jane`, needs access to the cluster. Working in `answers/033/`:

1. Create a private key `jane.key` and a certificate signing request `jane.csr` for common name `jane`, organisation `developers`.
2. Submit it as a Kubernetes CertificateSigningRequest named `jane` (signer `kubernetes.io/kube-apiserver-client`, valid for 1 day), approve it, and save the issued certificate as `jane.crt`.
3. Bind the existing Role `dev-reader` in namespace `dev` to user `jane` with a RoleBinding `jane-dev-reader`.
4. Create a kubeconfig file `jane.kubeconfig` with a context `jane@kind-cka` (set as its current context) that authenticates as jane against this cluster. Embed the certificates.
