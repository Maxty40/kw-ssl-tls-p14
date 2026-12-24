#!/usr/bin/env bash
# Pengayaan (Tugas 6): sertifikat dengan SAN untuk localhost.
# Setelah dijalankan: docker compose restart
set -e
cd "$(dirname "$0")"
mkdir -p certs
openssl req -x509 -newkey rsa:2048 -nodes \
  -keyout certs/server.key -out certs/server.crt \
  -days 365 -subj "/CN=localhost" \
  -addext "subjectAltName=DNS:localhost"
echo "Sertifikat dengan SAN localhost dibuat di folder certs/"
