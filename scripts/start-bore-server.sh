#!/usr/bin/env bash
# Sobe o bore server em background e verifica a porta de controle.
set -euo pipefail

CONTROL_PORT="${CONTROL_PORT:-7835}"

nohup bore server > bore.log 2>&1 &
sleep 2

echo "[+] Processo:"
pgrep -a bore || true

echo "[+] Porta ${CONTROL_PORT}:"
ss -tlnp | grep "${CONTROL_PORT}" || echo "[-] Porta ${CONTROL_PORT} não está escutando"

echo "[+] Acompanhe os logs com: tail -f bore.log"