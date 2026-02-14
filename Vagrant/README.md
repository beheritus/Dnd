# Vagrant K3s Cluster

This directory provisions a multi-node K3s cluster on VirtualBox using Vagrant.

## Topology

- Servers: `server001..serverNNN` (from `SERVER_COUNT`, adjusted to odd)
- Agents: `agent001..agent004` (fixed at 4)
- Node network used by K3s: bridged IPv4 address on each VM
- K3s control-plane endpoint: bridged IP of `server001`

```text
VirtualBox VM adapters

  Adapter 1: NAT (kept by VirtualBox/Vagrant for management)
  Adapter 2: Bridged (cluster traffic preferred)

K3s runtime behavior

  server001: k3s server --cluster-init
  server002..N: join server001 as servers
  agent001..004: join server001 as agents

  Node IP and flannel interface are auto-detected by preferring
  non-NAT IPv4 (skips 10.0.2.x when available).
```

## Access and users

Each node creates user `kiril` with:

- SSH key from host `~/.ssh/id_ed25519.pub` (or `KIRIL_PUBKEY_PATH`)
- Passwordless sudo (`NOPASSWD`)
- Kubeconfig at `/home/kiril/.kube/config`

So `kiril` can run cluster commands directly, for example:

```bash
kubectl get nodes -o wide
sudo systemctl status k3s
sudo systemctl status k3s-agent
```

## Requirements

- VirtualBox
- Vagrant

## Quick start

```bash
cd /Users/kiril/remote-dnd/Vagrant
vagrant up
```

If you have multiple host NICs and want to avoid interface prompts:

```bash
cd /Users/kiril/remote-dnd/Vagrant
BRIDGE_IFACE="en0: Wi-Fi (AirPort)" vagrant up
```

## Common commands

```bash
vagrant up
vagrant status
vagrant ssh server001
vagrant ssh agent001
vagrant provision
vagrant halt
vagrant destroy -f
```

## Configuration

- `SERVER_COUNT` (default: `1`)
- If even, it warns and subtracts 1.
- If `<= 0`, it warns and uses `1`.
- `BOX` (default: `bento/rockylinux-9`)
- `BRIDGE_IFACE` (optional bridge interface name)
- `SERVER_CPUS` (default: `2`)
- `SERVER_RAM_MB` (default: `2048`)
- `AGENT_CPUS` (default: `2`)
- `AGENT_RAM_MB` (default: `4096`)
- `K3S_VERSION` (optional, example: `v1.31.5+k3s1`)
- `KIRIL_PUBKEY_PATH` (optional, default: `~/.ssh/id_ed25519.pub`)

Example:

```bash
cd /Users/kiril/remote-dnd/Vagrant
BRIDGE_IFACE="en0: Wi-Fi (AirPort)" SERVER_COUNT=3 SERVER_RAM_MB=4096 vagrant up
```

## Shared artifacts

The provisioner writes cluster data to `.shared/`:

- `k3s.token` (join token)
- `k3s.yaml` (kubeconfig rewritten to `server001` bridged IP)
- `server-ip` (`server001` bridged IP)

Use kubeconfig from host:

```bash
export KUBECONFIG=/Users/kiril/remote-dnd/Vagrant/.shared/k3s.yaml
kubectl get nodes -o wide
```
