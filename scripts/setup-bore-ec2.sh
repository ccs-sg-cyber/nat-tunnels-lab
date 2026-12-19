#!/usr/bin/env bash
# Instala o bore na EC2 (Amazon Linux 2023) e o nmap-ncat.
set -euo pipefail

BORE_VERSION="${BORE_VERSION:-0.6.0}"
ARCH="$(uname -m)"

case "$ARCH" in
  x86_64)  TARGET="x86_64-unknown-linux-musl" ;;
  aarch64) TARGET="aarch64-unknown-linux-musl" ;;
  *) echo "Arquitetura não suportada: $ARCH"; exit 1 ;;
esac

BIN="bore-v${BORE_VERSION}-${TARGET}.tar.gz"
URL="https://github.com/ekzhang/bore/releases/download/v${BORE_VERSION}/${BIN}"

echo "[+] Baixando ${BIN}"
wget -q "$URL"

echo "[+] Extraindo e instalando"
tar -xzf "$BIN"
sudo mv bore /usr/local/bin/
sudo chmod +x /usr/local/bin/bore

echo "[+] Instalando nmap-ncat"
sudo dnf install -y nmap-ncat

echo "[+] Versão instalada:"
bore --version