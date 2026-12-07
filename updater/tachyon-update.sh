#!/usr/bin/env bash
set -euo pipefail

echo "Atualizando o TachyonOS..."

sudo apt-get update
sudo apt-get -y upgrade
sudo apt-get -y autoremove

if command -v flatpak >/dev/null 2>&1; then
  flatpak update -y || true
fi

if [ -d /usr/share/tachyonos/overlay ]; then
  sudo rsync -a /usr/share/tachyonos/overlay/ / || true
fi

echo "TachyonOS atualizado."
