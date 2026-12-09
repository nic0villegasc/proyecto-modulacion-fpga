#!/bin/zsh
# Doble clic en el Mac (abre Terminal, así macOS pide el permiso de cámara).
SL=${STREAMING_LASER:-$HOME/Documents/GitHub/streaming-laser}
cd "$(dirname "$0")"
"$SL/.venv/bin/python" call_main.py --sl "$SL" --peer 192.168.1.10 --board 192.168.1.10 --name Mac
