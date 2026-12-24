#!/usr/bin/env bash
# Membuat ulang sertifikat self-signed untuk lab.
# Sengaja memakai CN yang tidak cocok dan tanpa SAN (bahan analisis Tugas 4).
set -e
cd "$(dirname "$0")"
mkdir -p certs
openssl req -x509 -newkey rsa:2048 -nodes \
  -keyout certs/server.key -out certs/server.crt \
  -days 365 -subj "/CN=wrong-name.example"
echo "Sertifikat dibuat di folder certs/"
