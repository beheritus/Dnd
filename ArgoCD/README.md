# Argo CD (v3.3) for This Cluster

This directory installs Argo CD into its own namespace: `argocd`.

## Files

- `namespace.yaml`: dedicated namespace.
- `install.sh`: installs Argo CD `v3.3.0` by default.
- `check-version.sh`: verifies installed Argo CD tag starts with `v3.3`.
- `uninstall.sh`: removes Argo CD resources and namespace.

## Install

```bash
cd /Users/kiril/remote-dnd/ArgoCD
./install.sh
```

Optional overrides:

```bash
ARGOCD_NAMESPACE=argocd ARGOCD_VERSION=v3.3.0 ./install.sh
```

## Verify

```bash
kubectl -n argocd get pods
./check-version.sh
```

## Access UI

```bash
kubectl -n argocd port-forward svc/argocd-server 8080:443
```

Open: `https://localhost:8080`

Get admin password:

```bash
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d && echo
```

Login user: `admin`

## Uninstall

```bash
./uninstall.sh
```

