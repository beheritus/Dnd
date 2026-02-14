#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${ARGOCD_NAMESPACE:-argocd}"
ARGOCD_VERSION="${ARGOCD_VERSION:-v3.3.0}"
MANIFEST_URL="https://raw.githubusercontent.com/argoproj/argo-cd/${ARGOCD_VERSION}/manifests/install.yaml"

echo "Removing Argo CD ${ARGOCD_VERSION} from namespace ${NAMESPACE}..."

kubectl delete -n "${NAMESPACE}" -f "${MANIFEST_URL}" --ignore-not-found=true
kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true

echo "Uninstall requested."

