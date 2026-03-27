#!/usr/bin/env bash
set -euo pipefail

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "      CLEAR STORAGE VPS"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo
echo "Aksi yang akan dijalankan:"
echo "1. Stop semua container Docker"
echo "2. Prune Docker system + volumes"
echo "3. Hapus log container Docker"
echo "4. Tampilkan sisa disk"
echo

read -r -p "Lanjut clear storage? (y/N): " confirm
case "${confirm,,}" in
  y|yes) ;;
  *) echo "Dibatalkan."; exit 0 ;;
esac

echo
echo "[1/4] Stop semua container Docker..."
docker stop $(docker ps -aq) >/dev/null 2>&1 || true

echo "[2/4] Prune Docker system + volumes..."
docker system prune -af --volumes

echo "[3/4] Hapus log container Docker..."
rm -rf /var/lib/docker/containers/*/*-json.log || true

echo "[4/4] Cek sisa disk..."
df -h

echo
echo "Selesai clear storage."
