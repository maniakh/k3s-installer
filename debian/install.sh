#!/bin/bash
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "[ERROR] Run as root: sudo bash install.sh"
  exit 1
fi

echo "[INFO] Installing K3s..."

curl -sfL https://get.k3s.io | sh -
systemctl enable --now k3s

echo "[OK] K3s installed successfully."
k3s --version
echo "[INFO] Kubeconfig: /etc/rancher/k3s/k3s.yaml"
echo "[INFO] Usage: export KUBECONFIG=/etc/rancher/k3s/k3s.yaml && kubectl get nodes"