#!/bin/bash
set -euo pipefail
if [[ $EUID -ne 0 ]]; then echo "[ERROR] Run as root"; exit 1; fi
echo "[INFO] Removing K3s..."
if [[ -f /usr/local/bin/k3s-uninstall.sh ]]; then
  /usr/local/bin/k3s-uninstall.sh
else
  echo "[WARN] k3s-uninstall.sh not found."
fi
echo "[OK] K3s removed."