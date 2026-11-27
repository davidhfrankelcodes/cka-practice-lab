#!/usr/bin/env bash
source "$(dirname "$0")/../../lib/common.sh"
cd "$ANS"     # answers/033
openssl genrsa -out jane.key 2048
openssl req -new -key jane.key -out jane.csr -subj "/CN=jane/O=developers"
kubectl apply -f - <<YAML
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: jane
spec:
  request: $(base64 -w0 < jane.csr)
  signerName: kubernetes.io/kube-apiserver-client
  expirationSeconds: 86400
  usages: [client auth]
YAML
kubectl certificate approve jane
kubectl get csr jane -o jsonpath='{.status.certificate}' | base64 -d > jane.crt
kubectl -n dev create rolebinding jane-dev-reader --role=dev-reader --user=jane

# Build the kubeconfig: same cluster (server + CA) as yours, jane's credentials.
server=$(kubectl config view --minify -o jsonpath='{.clusters[0].cluster.server}')
kubectl config view --raw --minify -o jsonpath='{.clusters[0].cluster.certificate-authority-data}' | base64 -d > ca.crt
KC="--kubeconfig=jane.kubeconfig"
kubectl config $KC set-cluster kind-cka --server="$server" --certificate-authority=ca.crt --embed-certs
kubectl config $KC set-credentials jane --client-certificate=jane.crt --client-key=jane.key --embed-certs
kubectl config $KC set-context jane@kind-cka --cluster=kind-cka --user=jane --namespace=dev
kubectl config $KC use-context jane@kind-cka
kubectl $KC get pods
