#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${ARGOCD_NAMESPACE:-argocd}"
ARGOCD_VERSION="${ARGOCD_VERSION:-v3.3.0}"
MANIFEST_URL="https://raw.githubusercontent.com/argoproj/argo-cd/${ARGOCD_VERSION}/manifests/install.yaml"

echo "Installing Argo CD ${ARGOCD_VERSION} into namespace ${NAMESPACE}..."

kubectl apply -f "$(dirname "$0")/namespace.yaml"
kubectl apply -n "${NAMESPACE}" -f "${MANIFEST_URL}"

echo "Waiting for Argo CD pods to become Ready..."
kubectl -n "${NAMESPACE}" wait --for=condition=Ready pod -l app.kubernetes.io/part-of=argocd --timeout=10m

echo
echo "Argo CD install requested."
echo "Check pods with: kubectl -n ${NAMESPACE} get pods"
echo "Port-forward UI with: kubectl -n ${NAMESPACE} port-forward svc/argocd-server 8080:443"
