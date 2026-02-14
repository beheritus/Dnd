#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${ARGOCD_NAMESPACE:-argocd}"
EXPECTED_PREFIX="${ARGOCD_EXPECTED_PREFIX:-v3.3}"

IMAGE="$(kubectl -n "${NAMESPACE}" get deploy argocd-server -o jsonpath='{.spec.template.spec.containers[0].image}')"
TAG="${IMAGE##*:}"

echo "argocd-server image: ${IMAGE}"

if [[ "${TAG}" == ${EXPECTED_PREFIX}* ]]; then
  echo "Version check passed: ${TAG} matches ${EXPECTED_PREFIX}*"
else
  echo "Version check failed: expected ${EXPECTED_PREFIX}*, got ${TAG}" >&2
  exit 1
fi

