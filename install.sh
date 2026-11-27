#!/usr/bin/env bash
# Installs the tools the CKA lab needs: kind, kubectl, helm (pinned, checksum-verified).
# Requirements: Linux (x86_64 or arm64), Docker running and usable by your user, ~4 GB RAM.
# Usage: ./install.sh            installs into ~/.local/bin
#        PREFIX=/usr/local/bin sudo -E ./install.sh
set -euo pipefail
KIND_VERSION=v0.33.0
KUBE_MINOR=1.37            # kubectl tracks the kind node image (Kubernetes v1.37)
HELM_VERSION=v4.3.2
PREFIX=${PREFIX:-$HOME/.local/bin}

die() { echo "error: $*" >&2; exit 1; }
say() { printf '\033[1m==> %s\033[0m\n' "$*"; }

[[ $(uname -s) == Linux ]] || die "only Linux is supported"
case $(uname -m) in x86_64|amd64) ARCH=amd64 ;; aarch64|arm64) ARCH=arm64 ;; *) die "unsupported CPU: $(uname -m)" ;; esac
for c in curl tar sha256sum openssl; do command -v $c >/dev/null || die "missing '$c'; install it with your package manager"; done
command -v docker >/dev/null || die "Docker not found. Install it: https://docs.docker.com/engine/install/"
docker info >/dev/null 2>&1 || die "can't talk to Docker. Start it, and add yourself to the docker group: sudo usermod -aG docker \$USER (then log out and in)"
mem=$(awk '/MemTotal/{print int($2/1024/1024)}' /proc/meminfo)
(( mem >= 4 )) || echo "warning: ${mem} GB RAM; the 3-node lab needs about 2 GB free"

TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
mkdir -p "$PREFIX"

have() { command -v "$1" >/dev/null && "$@" 2>/dev/null | grep -q "$VER"; }

say "kind $KIND_VERSION"
VER=${KIND_VERSION#v}
if have kind version; then echo "    already installed"; else
  curl -fsSLo "$TMP/kind" "https://github.com/kubernetes-sigs/kind/releases/download/$KIND_VERSION/kind-linux-$ARCH"
  echo "$(curl -fsSL "https://github.com/kubernetes-sigs/kind/releases/download/$KIND_VERSION/kind-linux-$ARCH.sha256sum" | awk '{print $1}')  $TMP/kind" | sha256sum -c --quiet
  install -m 0755 "$TMP/kind" "$PREFIX/kind"; fi

KUBECTL_VERSION=$(curl -fsSL "https://dl.k8s.io/release/stable-$KUBE_MINOR.txt")
say "kubectl $KUBECTL_VERSION"
VER=$KUBECTL_VERSION
if have kubectl version --client; then echo "    already installed"; else
  curl -fsSLo "$TMP/kubectl" "https://dl.k8s.io/release/$KUBECTL_VERSION/bin/linux/$ARCH/kubectl"
  echo "$(curl -fsSL "https://dl.k8s.io/release/$KUBECTL_VERSION/bin/linux/$ARCH/kubectl.sha256")  $TMP/kubectl" | sha256sum -c --quiet
  install -m 0755 "$TMP/kubectl" "$PREFIX/kubectl"; fi

say "helm $HELM_VERSION"
VER=$HELM_VERSION
if have helm version; then echo "    already installed"; else
  f=helm-$HELM_VERSION-linux-$ARCH.tar.gz
  curl -fsSLo "$TMP/$f" "https://get.helm.sh/$f"
  echo "$(curl -fsSL "https://get.helm.sh/$f.sha256sum" | awk '{print $1}')  $TMP/$f" | sha256sum -c --quiet
  tar -xzf "$TMP/$f" -C "$TMP" && install -m 0755 "$TMP/linux-$ARCH/helm" "$PREFIX/helm"; fi

# Multi-node kind clusters exhaust the default inotify limits on many distros.
if (( $(cat /proc/sys/fs/inotify/max_user_instances) < 512 )); then
  say "Raising inotify limits (needed for multi-node kind; uses sudo)"
  if printf 'fs.inotify.max_user_watches = 524288\nfs.inotify.max_user_instances = 512\n' | sudo tee /etc/sysctl.d/99-kind.conf >/dev/null \
     && sudo sysctl -q -p /etc/sysctl.d/99-kind.conf; then echo "    done"
  else echo "warning: could not set inotify limits; if nodes fail to start, see https://kind.sigs.k8s.io/docs/user/known-issues/"; fi
fi

case ":$PATH:" in *":$PREFIX:"*) ;; *) echo; echo "note: add $PREFIX to your PATH (e.g. in ~/.bashrc): export PATH=\"$PREFIX:\$PATH\"" ;; esac
echo; say "Done. Next: source profile && cka up"
